class User < ApplicationRecord

	has_secure_password
	# presence: true ensure that the value is not blank or empty
	# length minimum, maximum, is → exact length, within or in → range
	validates :name, presence: true, length: {maximum: 15, minimum: 3}

	# Conditional Validations
	# Run only if certain conditions are met

	# all_nil: true or false
	# all_blank: true or false

	# uniqueness - Ensures no two records have the same value.
	#  Format Validates a string with a regular expression.
  	validates :email, format: { with: /\A[^@\s]+@[^@\s]+\z/, message: "must be valid" }

  	# numericality Options: greater_than, greater_than_or_equal_to, less_than, less_than_or_equal_to, equal_to
  	# , odd, even, only_integer
  	validates :age, numericality: { greater_than: 18, less_than: 70 }
  	validates :password, length: { minimum: 6}

  	# define Enum for User status
  	enum status: {onboarding: 0,  active: 1, inactive: 2, pending_verification: 2, banned: 3 }

  	# # Callback
  	# before_validation
	# after_validation
	# before_save
  	# before_create / before_update
  	# around_create / around_update
	# after_create / after_update
	# after_save
	# after_commit

	before_save :change_status_user, if: :check_name
	before_update :change_status_on_email_update, if: :email_changed?
	after_create_commit :send_user_invite

# Before Save

# Use _changed?, _was, _change, _change_to_be_saved, will_save_change_to_attribute?

# Great for before_validation / before_save callbacks.

# After Save

# Use _previous_change, saved_change_to_attribute?, saved_change_to_attribute, saved_changes, previous_changes

# Perfect for auditing or triggering after-save actions.

# Deprecation / Rails 5+

# _change and _changed? are still available, but Rails recommends _change_to_be_saved / will_save_change_to_attribute? for before-save checks.

	# around_update :log_value

	default_scope { where.not(status: 'banned') }

	def log_value
		p status_changed?, status_was, status_change_to_be_saved, will_save_change_to_attribute?(:age)
		p self, "before_update"
		yield
		p self, 'after_update'
		p status_change, previous_changes, saved_changes
		true
	end

	def check_name
		name.include?('ser')
		name.include?('ser')
	end

	def change_status_user
		# setting status to active for admin user
		self.status = "active"
	end

	def change_status_on_email_update
		self.status = "onboarding"
	end

	def send_user_invite
		p 'method called'
		UserMailer.welcome_email(self).deliver_now
	end
end
