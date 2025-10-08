# require 'http' 
# require 'json' 

# class AnthropicClient 
#     BASE = "https://api.anthropic.com/v1" 
#     def initialize(api_key: ENV['ANTHROPIC_API_KEY'], model: ENV['ANTHROPIC_MODEL'] || 'claude-sonnet-4-5') 
#         @api_key = api_key 
#         @model = model 
#         raise "ANTHROPIC_API_KEY not set" unless @api_key && !@api_key.empty? 
#     end 
    
#     def call(prompt, max_tokens: 400) 
#         payload = { 
#             model: @model, 
#             messages: [{ role: "user", content: prompt }], 
#             max_tokens: max_tokens 
#             } 
#             resp = HTTP.auth("Bearer #{@api_key}") 
#                 .headers("Content-Type" => "application/json") 
#                 .post("#{BASE}/messages", json: payload) 
#             raise "Anthropic #{resp.code}: #{resp.body.to_s}" unless resp.status.success? 
#             data = JSON.parse(resp.body.to_s) 
#             normalize_response(data) 
#     end

    

#     private 
#     # Best-effort normalizer similar to Flask version 
#     def normalize_response(data) 
#         # Some responses may have 'content' string 
#         if data.is_a?(Hash) 
#             # try common keys 
#             %w[content output text message completion response].each do |k| 
#                 if data[k].is_a?(String) 
#                     return data[k] 
#                 elsif data[k].is_a?(Array) 
#                     parts = data[k].map { |e| extract_text_from_item(e) }.compact 
#                     return parts.join("\n\n") unless parts.empty? 
#                 end 
#             end 
#             # sometimes top-level keys nested 
#             if data['choices'].is_a?(Array) 
#                 pieces = data['choices'].map { |c| extract_text_from_item(c) }.compact 
#                 return pieces.join("\n\n") unless pieces.empty? 
#             end 
#         end 
#         data.to_s 
#     end

#     def extract_text_from_item(item) 
#         return item['text'] if item.is_a?(Hash) && item['text'].is_a?(String) 
#         return item['content'] if item.is_a?(Hash) && item['content'].is_a?(String) 
#         return item.to_s if item.is_a?(String) 
#         nil 
#     end 
# end

# lib/anthropic_client.rb
require 'http'
require 'json'

class AnthropicClient
  BASE_URL = "https://api.anthropic.com/v1"

  def initialize
    @api_key = ENV["ANTHROPIC_API_KEY"]
    @model = "claude-sonnet-4-5"

    raise "Missing Anthropic API key! Set ANTHROPIC_API_KEY in .env" if @api_key.nil? || @api_key.strip.empty?
  end

  def call(prompt, max_tokens: 400)
    payload = {
      model: @model,
      messages: [{ role: "user", content: prompt }],
      max_tokens: max_tokens
    }

    response = HTTP.headers(
      "Content-Type" => "application/json",
      "x-api-key" => @api_key,   # ✅ Anthropic now expects x-api-key header (not Authorization)
      "anthropic-version" => "2023-06-01"
    ).post("#{BASE_URL}/messages", json: payload)

    if response.status.success?
      body = JSON.parse(response.to_s)
      return body.dig("content", 0, "text") || body.to_s
    else
      raise "Anthropic API Error #{response.status}: #{response.to_s}"
    end
  end
end
