# Mini-Upwork

A simplified freelance platform where clients post jobs and freelancers apply to them. Built with Ruby on Rails 8.1, featuring role-based authentication, job management, and application tracking.

## Features

- **User Authentication**: Sign up, log in, and log out with role selection (client or freelancer)
- **Job Management**: Clients can create, edit, and delete job postings
- **Applications**: Freelancers can apply to jobs; clients can view and manage applicants
- **User Profiles**: View your activity, posted jobs, or submitted applications
- **Search & Filter**: Search jobs by title and filter by category
- **Authorization**: Role-based access control using Pundit
- **Modern UI**: Responsive design with Tailwind CSS

## Technology Stack

- **Backend**: Ruby on Rails 8.1.1
- **Database**: SQLite
- **Authentication**: Devise
- **Authorization**: Pundit
- **Frontend**: Slim templates, Tailwind CSS 4.x
- **JavaScript**: Stimulus, Turbo Rails

## Design Patterns

- Service Object Pattern
- Strategy Pattern (for filtering)
- Result Object Pattern
- Policy Pattern (Pundit)

## Prerequisites

- Ruby 3.2.6 or higher
- Rails 8.1.1
- Bundler

## Setup

1. Clone the repository:
```bash
git clone <repository-url>
cd mini-upwork
```

2. Install dependencies:
```bash
bundle install
```

3. Set up the database:
```bash
rails db:create
rails db:migrate
rails db:seed
```

4. Start the server:
```bash
bin/dev
```

The application will be available at `http://localhost:3000`

## Seed Data

The seed file creates sample data for testing:
- 2 client users: `client@example.com`, `employer@example.com`
- 2 freelancer users: `freelancer@example.com`, `developer@example.com`
- 5 sample jobs
- 4 sample applications

All seed users have the password: `password123`

## Usage

### As a Client:
1. Sign up and select "Post jobs (Client)" role
2. Create job postings with title, description, category, and budget
3. View applications from freelancers
4. Accept or reject applications

### As a Freelancer:
1. Sign up and select "Apply to jobs (Freelancer)" role
2. Browse available jobs
3. Apply to jobs with a cover letter
4. View your application status

## Project Structure

```
app/
  controllers/     # Thin controllers using service objects
  models/          # ActiveRecord models with validations
  services/        # Business logic (Service Object Pattern)
    jobs/          # Job-related services
      filters/     # Filter strategies (Strategy Pattern)
    applications/  # Application services
    users/         # User services
  policies/        # Pundit authorization policies
  views/           # Slim templates with Tailwind CSS
```

## Running Tests

```bash
rails test
```

## Code Quality

- RuboCop for code style
- Brakeman for security analysis
- Bundler Audit for gem vulnerabilities

## License

This project is part of a learning exercise.
