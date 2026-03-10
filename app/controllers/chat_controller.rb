class ChatController < ApplicationController
  def ask
    client = OpenAI::Client.new(
      access_token: ENV['OPENAI_API_KEY']
    )

    response = client.chat(
      parameters: {
        model: "gpt-4o-mini",
        messages: [
          { role: "user", content: params[:question] }
        ]
      }
    )

    @answer = response.dig("choices", 0, "message", "content")
    render :index
  end
end