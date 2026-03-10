class UserMailer < ApplicationMailer
  default from: "notifications@example.com"

  def welcome_email(user)
    p user
    @url  = "http://example.com/login"
    @user = user
    mail(to: user, subject: "Welcome to My Awesome Site")
  end
end
