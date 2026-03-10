require_relative "../../config/environment"

last_user_id = User.last.id + 1

5.times do 
	User.create(name: "User_#{last_user_id}", age: rand(18..40), email: "example#{last_user_id}@sample.com")
	last_user_id +=1
end