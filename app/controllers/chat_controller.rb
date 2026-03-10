class ChatController < ApplicationController
  def ask
    client = OpenAI::Client.new(
      access_token: ''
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