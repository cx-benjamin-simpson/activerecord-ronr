# Usage: rails runner active_record_demo.rb

puts "--- 1. create ---"
# create: Instantiates a new object, validates it, and saves it to the database.
user1 = User.create(name: "Alice", email: "alice@example.com")
puts "Created User: #{user1.inspect}"

puts "\n--- 2. create! ---"
# create!: Same as create, but raises ActiveRecord::RecordInvalid if validation fails.
begin
  user2 = User.create!(name: "Bob", email: "bob@example.com")
  puts "Created User (bang!): #{user2.inspect}"
rescue ActiveRecord::RecordInvalid => e
  puts "Creation failed: #{e.message}"
end

puts "\n--- 3. save ---"
# save: Saves the model. Returns true if successful, false otherwise.
user3 = User.new(name: "Charlie", email: "charlie@example.com")
if user3.save
  puts "Saved User: #{user3.inspect}"
else
  puts "Failed to save user"
end

puts "\n--- 4. save! ---"
# save!: Saves the model. Raises ActiveRecord::RecordInvalid if validation fails.
user4 = User.new(name: "David", email: "david@example.com")
begin
  user4.save!
  puts "Saved User (bang!): #{user4.inspect}"
rescue ActiveRecord::RecordInvalid => e
  puts "Save failed: #{e.message}"
end

puts "\n--- 5. find_by ---"
# find_by: Finds the first record matching the specified conditions.
found_user = User.find_by(email: "alice@example.com")
puts "Found User by email 'alice@example.com': #{found_user.inspect}"

puts "\n--- 6. where ---"
# where: Returns a collection of objects matching the conditions.
users_starting_with_a = User.where("name LIKE ?", "A%")
puts "Users starting with 'A': #{users_starting_with_a.pluck(:name)}"

puts "\n--- 7. update ---"
# update: Updates the attributes of the model and saves it.
if user1.update(name: "Alice Updated")
  puts "Updated User 1: #{user1.inspect}"
else
  puts "Update failed"
end

puts "\n--- 8. update! ---"
# update!: Updates attributes and saves, raising exception on failure.
begin
  user2.update!(name: "Bob Updated")
  puts "Updated User 2 (bang!): #{user2.inspect}"
rescue ActiveRecord::RecordInvalid => e
  puts "Update failed: #{e.message}"
end

puts "\n--- 9. order ---"
# order: Returns records ordered by the specified column(s).
ordered_users = User.order(created_at: :desc)
puts "Users ordered by creation date (desc):"
ordered_users.each { |u| puts "  - #{u.name} (created at #{u.created_at})" }

puts "\n--- 10. pluck ---"
# pluck: Queries the database for specific columns and returns an array of values.
all_emails = User.pluck(:email)
puts "All User Emails: #{all_emails.inspect}"

puts "\n--- 11. joins ---"
# joins: Performs a SQL JOIN.
# First, let's create some posts for our users to make this meaningful.
Post.create(title: "Alice's First Post", body: "Hello World", user: user1)
Post.create(title: "Bob's Thoughts", body: "Ruby is cool", user: user2)

# Find users who have posts.
users_with_posts = User.joins(:posts).distinct
puts "Users who have posts:"
users_with_posts.each { |u| puts "  - #{u.name}" }
