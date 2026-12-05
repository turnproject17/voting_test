# frozen_string_literal: true

require "net/http"
require "json"

module Billetto
  class Client
    class ApiError < StandardError; end

    def initialize
      @base_url = 'https://billetto.dk/'
      @token = 'BLT2KPAJSYG5K9W16EC9C7XPC:DgRkbZpWZkM16X9FeA86WaSDMcUNbcjvCAh4vmaEW4PIkyy8XK'
    end

    def get(path, params = {})
      uri = URI.join(@base_url, "api/v3/public#{path}")
      uri.query = URI.encode_www_form(params) if params.present?
      request = Net::HTTP::Get.new(uri)
      request["Accept"] = "application/json"
      request["Api-Keypair"] = "#{@token}"

      response = Net::HTTP.start(
        uri.hostname,
        uri.port,
        use_ssl: uri.scheme == "https"
      ) do |http|
        http.request(request)
      end

      unless response.is_a?(Net::HTTPSuccess)
        raise ApiError, "Billetto API error: #{response.code} - #{response.body}"
      end

      JSON.parse(response.body)
    rescue JSON::ParserError => e
      raise ApiError, "Invalid Billetto API response: #{e.message}"
    end
  end
end
