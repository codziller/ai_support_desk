# AI Support Desk

A modern, multi-tenant SaaS application for AI-powered support ticket management built with Ruby on Rails.

## Overview

AI Support Desk is a comprehensive support ticket management system that demonstrates modern Rails best practices, real-time updates, and AI integration capabilities. Built with performance and scalability in mind, it showcases:

- Multi-tenant architecture with workspaces
- Real-time ticket updates using Hotwire (Turbo + Stimulus)
- Background job processing for AI summarization
- Performance-optimized database queries with proper indexing
- Activity logging for audit trails

## Tech Stack

- **Framework**: Ruby on Rails 8.1.1
- **Ruby Version**: 3.4.0
- **Database**: PostgreSQL 17
- **Frontend**: Hotwire (Turbo + Stimulus), Importmap
- **Background Jobs**: Active Job (with Solid Queue)
- **Testing**: RSpec
- **Styling**: Tailwind CSS classes

## Key Features

### Multi-Tenant Architecture

- **Workspaces**: Companies can have their own isolated workspace
- **Users**: Each user belongs to a workspace with scoped access
- **Data Isolation**: All queries are scoped to the current workspace

### Ticket Management

- **CRUD Operations**: Full create, read, update, delete functionality
- **Status Tracking**: Open, In Progress, Resolved, Closed
- **Priority Levels**: Low, Medium, High, Critical
- **User Assignment**: Tickets are assigned to users within a workspace

### Real-Time Updates (Hotwire)

- **Turbo Streams**: New tickets appear instantly without page refresh
- **Live Updates**: Ticket list updates in real-time when tickets are created/updated
- **Turbo Frames**: Efficient partial page updates

### Background Processing

- **AI Summarization**: Automatic ticket summarization using LLM integration
- **Async Jobs**: Powered by Active Job with Solid Queue
- **LLM Client**: Abstracted LLM integration (ready for OpenAI API)

### Performance Optimization

- **Database Indexes**:
  - Single column index on `workspace_id`
  - Composite index on `[:workspace_id, :created_at]` for optimized sorting
- **N+1 Prevention**: Uses `includes(:user)` to eager load associations
- **Query Optimization**: Scoped queries with proper indexing

### Activity Logging

- **Audit Trail**: All ticket creation actions are logged
- **JSONB Metadata**: Flexible metadata storage for extensibility
- **Workspace Scoped**: Activity logs are scoped to workspaces

## Architecture Highlights

### Models

- `Workspace` - Multi-tenant container
- `User` - Belongs to workspace, creates tickets
- `Ticket` - Core entity with status, priority, and description
- `ActivityLog` - Audit trail with JSONB metadata

### Controllers

- `SessionsController` - Simple session-based authentication
- `TicketsController` - Full CRUD with Turbo Stream support
- `DashboardController` - Main landing page

### Background Jobs

- `SummariseTicketJob` - Generates AI summaries for tickets

### Services

- `LlmClient` - Abstracted LLM integration layer

## How to Run Locally

### Prerequisites

- Ruby 3.4.0
- PostgreSQL 17
- Bundler

### Setup

1. **Clone the repository** (or navigate to the project directory):

2. **Install dependencies**:

   ```bash
   bundle install
   ```

3. **Configure PostgreSQL**:

   Update `
   ` with your PostgreSQL credentials if needed. The default configuration uses:

   - Username: `postgres`
   - Password: `postgres`
   - Host: `127.0.0.1`
   - Port: `5432`

4. **Create and setup database**:

   ```bash
   bin/rails db:create
   bin/rails db:migrate
   bin/rails db:seed
   ```

5. **Start the server**:

   ```bash
   bin/rails server
   ```

6. **Access the application**:

   Open your browser and navigate to `http://localhost:3000`

   **Login credentials** (from seed data):

   - Email: `demo@example.com`

### Running Tests

```bash
bundle exec rspec
```

## Performance & Scaling Considerations

### Database Optimization

- **Composite Indexes**: The `[:workspace_id, :created_at]` index significantly improves query performance for the ticket list
- **Eager Loading**: Using `includes(:user)` prevents N+1 queries when displaying ticket lists
- **Connection Pooling**: Configured for optimal concurrent request handling

### Scaling Strategy

- **Multi-tenancy**: Built-in workspace isolation allows horizontal scaling
- **Background Jobs**: CPU-intensive tasks (LLM calls) are offloaded to background workers
- **Caching Ready**: Structure supports Redis caching for frequently accessed data
- **Read Replicas**: Query patterns support read replica implementation

## Future Enhancements

- Complete OpenAI API integration for real LLM summarization
- WebSocket support for real-time collaborative features
- Full-text search using PostgreSQL or Elasticsearch
- File attachments for tickets
- Email notifications
- Advanced role-based access control (RBAC)
- API endpoints for third-party integrations
- Ticket comments and conversation threads

## Development Notes

This project was built to demonstrate:

1. Modern Rails 8 conventions and best practices
2. Hotwire for reactive UI without JavaScript frameworks
3. Multi-tenant SaaS architecture patterns
4. Background job processing and integration patterns
5. Performance optimization through proper indexing
6. Test-driven development with RSpec

## License

This project is available as open source under the terms of the MIT License.
