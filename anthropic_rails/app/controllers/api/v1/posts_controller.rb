module Api 
    module V1 
        class PostsController < ApplicationController 
            before_action :require_api_key! 
            
            def create 
                topic = params.require(:topic) 
                length = (params[:length] || 150).to_i 
                prompt = Prompts::LINKEDIN_POST_PROMPT % { topic: topic, length: length } 
                client = AnthropicClient.new 
                out = client.call(prompt) 
                render json: { prompt: prompt, post: out }, status: :ok 
            rescue ActionController::ParameterMissing => e 
                render json: { error: e.message }, status: :bad_request 
            rescue => e 
                Rails.logger.error(e.message) 
                render json: { error: "Server error: #{e.message}" }, status: :internal_server_error 
            end

            private 
            
            def require_api_key! 
                expected = ENV['API_KEY_HEADER'] 
                return true if expected.blank? # allow open if not set (dev convenience) 
                provided = request.headers['x-api-key'].to_s 
                unless provided.present? && ActiveSupport::SecurityUtils.secure_compare(provided, expected) 
                    head :unauthorized 
                end 
            end 
        end 
    end 
end