class ChatController < ApplicationController
  def ask
    client = OpenAI::Client.new(
      access_token: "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"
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