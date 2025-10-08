module Api 
    module V1 
        class AnalyzerController < ApplicationController 
            before_action :require_api_key! 
            def create 
                post_text = params.require(:post_text) 
                prompt = Prompts::POST_ANALYZER_PROMPT % { post_text: post_text } 
                out = AnthropicClient.new.call(prompt) 
                render json: { prompt: prompt, analysis: out }, status: :ok 
            rescue ActionController::ParameterMissing => e 
                render json: { error: e.message }, status: :bad_request 
            rescue => e 
                Rails.logger.error(e.message) 
                render json: { error: "Server error: #{e.message}" }, status: :internal_server_error 
            end

            private 
            
            def require_api_key! 
                expected = ENV['API_KEY_HEADER'] 
                return true if expected.blank? 
                provided = request.headers['x-api-key'].to_s 
                unless provided.present? && ActiveSupport::SecurityUtils.secure_compare(provided, expected) 
                    head :unauthorized 
                end 
            end 
        end 
    end 
end