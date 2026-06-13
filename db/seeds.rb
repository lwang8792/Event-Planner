# Clear existing data
Registration.destroy_all
Comment.destroy_all
Event.destroy_all
Category.destroy_all
User.destroy_all

puts "Creating users..."

user1 = User.create!(
  name: "Alice",
  email: "alice@example.com",
  password: "password"
)

user2 = User.create!(
  name: "Bob",
  email: "bob@example.com",
  password: "password"
)

puts "Creating categories..."

academic = Category.create!(name: "Academic")
social = Category.create!(name: "Social")
career = Category.create!(name: "Career")
sports = Category.create!(name: "Sports")

puts "Creating events..."

event1 = Event.create!(
  title: "Final Exam Study Session",
  description: "Prepare for finals together.",
  location: "Library",
  event_date: Date.today + 3,
  start_time: "18:00",
  end_time: "20:00",
  capacity: 20,
  user: user1,
  category: academic
)

event2 = Event.create!(
  title: "Career Fair",
  description: "Meet recruiters and employers.",
  location: "Benson Center",
  event_date: Date.today + 7,
  start_time: "10:00",
  end_time: "14:00",
  capacity: 100,
  user: user1,
  category: career
)

event3 = Event.create!(
  title: "Basketball Tournament",
  description: "Friendly campus competition.",
  location: "Gym",
  event_date: Date.today + 10,
  start_time: "13:00",
  end_time: "17:00",
  capacity: 30,
  user: user2,
  category: sports
)

event4 = Event.create!(
  title: "Movie Night",
  description: "Watch a movie with friends.",
  location: "Student Center",
  event_date: Date.today + 5,
  start_time: "19:00",
  end_time: "22:00",
  capacity: 50,
  user: user2,
  category: social
)

puts "Creating registrations..."

Registration.create!(user: user1, event: event3)
Registration.create!(user: user2, event: event1)
Registration.create!(user: user2, event: event2)

puts "Creating comments..."

Comment.create!(
  body: "Looking forward to it!",
  user: user2,
  event: event1
)

Comment.create!(
  body: "This should be helpful.",
  user: user1,
  event: event2
)

Comment.create!(
  body: "Can't wait!",
  user: user1,
  event: event4
)

puts "Done!"