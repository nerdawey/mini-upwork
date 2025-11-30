puts "Seeding database..."

client1 = User.find_or_create_by!(email: "client@example.com") do |user|
  user.password = "password123"
  user.role = "client"
  user.name = "John Smith"
  user.phone = "+1 (555) 123-4567"
  user.country = "United States"
end

client2 = User.find_or_create_by!(email: "employer@example.com") do |user|
  user.password = "password123"
  user.role = "client"
  user.name = "Sarah Johnson"
  user.phone = "+1 (555) 987-6543"
  user.country = "United States"
end

freelancer1 = User.find_or_create_by!(email: "freelancer@example.com") do |user|
  user.password = "password123"
  user.role = "freelancer"
  user.name = "Michael Chen"
  user.phone = "+44 20 7946 0958"
  user.country = "United Kingdom"
end

freelancer2 = User.find_or_create_by!(email: "developer@example.com") do |user|
  user.password = "password123"
  user.role = "freelancer"
  user.name = "Emma Rodriguez"
  user.phone = "+1 (555) 456-7890"
  user.country = "Canada"
end

if Job.count == 0
  job1 = Job.create!(
    title: "Build a React E-commerce Website",
    description: "Looking for an experienced React developer to build a modern e-commerce platform with shopping cart, payment integration, and admin dashboard. Must have experience with React hooks, Redux, and RESTful APIs.",
    category: "web_development",
    budget: 5000.00,
    status: "open",
    user: client1
  )

  job2 = Job.create!(
    title: "Logo Design for Tech Startup",
    description: "Need a professional logo design for our new tech startup. Looking for something modern, minimalist, and memorable. Should work well in both digital and print formats.",
    category: "design",
    budget: 500.00,
    status: "open",
    user: client1
  )

  job3 = Job.create!(
    title: "Content Writing for Blog",
    description: "Seeking a skilled content writer to create 10 blog posts about web development best practices. Articles should be SEO-optimized, well-researched, and engaging.",
    category: "writing",
    budget: 800.00,
    status: "open",
    user: client2
  )

  job4 = Job.create!(
    title: "Social Media Marketing Campaign",
    description: "Need help launching a social media marketing campaign for our product launch. Looking for someone with experience in Facebook, Instagram, and LinkedIn advertising.",
    category: "marketing",
    budget: 1500.00,
    status: "in_progress",
    user: client2
  )

  job5 = Job.create!(
    title: "Ruby on Rails API Development",
    description: "Looking for a Rails developer to build a RESTful API for a mobile application. Must have experience with Rails, PostgreSQL, and API design best practices.",
    category: "web_development",
    budget: 3000.00,
    status: "open",
    user: client1
  )

  Application.create!(
    job: job1,
    user: freelancer1,
    message: "I have 5 years of experience building React applications. I've worked on several e-commerce projects and am familiar with payment integrations. I can deliver a high-quality solution within your budget.",
    status: "pending"
  )

  Application.create!(
    job: job1,
    user: freelancer2,
    message: "Full-stack developer here with extensive React experience. I've built multiple e-commerce platforms and can handle both frontend and backend if needed. Let's discuss your requirements!",
    status: "accepted"
  )

  Application.create!(
    job: job2,
    user: freelancer1,
    message: "I'm a graphic designer specializing in logo design. I've created logos for over 50 startups. I can provide multiple concepts and revisions until you're happy with the result.",
    status: "pending"
  )

  Application.create!(
    job: job3,
    user: freelancer2,
    message: "Content writer with 7 years of experience in tech writing. I've written for major tech blogs and understand SEO best practices. I can deliver engaging, well-researched content.",
    status: "pending"
  )

  puts "Created #{User.count} users"
  puts "Created #{Job.count} jobs"
  puts "Created #{Application.count} applications"
  puts "Seeding complete!"
else
  puts "Database already has data. Skipping seed."
end
