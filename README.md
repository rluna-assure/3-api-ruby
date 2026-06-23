# Rails API - Wiki Posts

This is a Ruby on Rails API application that manages "Wiki Posts". It provides endpoints for creating, reading, updating, and deleting wiki posts, along with support for different response formats and token-based authentication.

## Features

- **CRUD Operations**: Full Create, Read, Update, and Delete capabilities for `WikiPost` resources (`id`, `title`, `content`, `author`).
- **Pagination**: The `index` endpoint supports `page` and `limit` parameters to paginate through records.
- **Authentication**: Endpoints are protected via Token-based HTTP authentication. Clients must pass a valid token via the `Authorization: Bearer <token>` header, matching the `WIKI_API_KEY` environment variable.
- **Data Serialization**: Custom JSON serialization for single record responses (`WikiPostSerializer`).
- **Export Capabilities**:
  - XML Export: Fetch all posts in XML format via `/api/v1/wiki_posts/xml`.
  - CSV Export: Download all posts as a CSV file via `/api/v1/wiki_posts/csv`.
- **Environment Configuration**: Uses the `dotenv-rails` gem to easily load environment variables from a `.env` file during development.

## Recent Progress & Fixes

Here is a log of the recent troubleshooting and development steps we performed to get the API running smoothly:

### 1. Database Migration Fix (`no such table: wiki_posts`)
When hitting the endpoint `http://127.0.0.1:3000/api/v1/wiki_posts`, we encountered an `SQLite3::SQLException` because the `wiki_posts` table did not exist. 
- **Solution:** Generated a migration to create the `wiki_posts` table with `title` (string) and `content` (text) columns, and then ran `rails db:migrate`.

### 2. Naming Convention Fix (`uninitialized constant`)
Encountered a `NameError: uninitialized constant Api::V1::WikiPostsController::WikiPost`.
- **Cause:** In Rails, model class names are singular (`WikiPost`), so the file name must also be singular (`wiki_post.rb`).
- **Solution:** Renamed `app/models/wiki_posts.rb` to `app/models/wiki_post.rb` to allow correct autoloading.

### 3. Database Seeding
To test the API endpoint properly, we seeded initial data.
- **Solution:** Updated `db/seeds.rb` to create sample `WikiPost` records and executed `rails db:seed`.

### 4. Adding the `author` Field
Needed to add an `author` field to the `WikiPost` model.
- **Solution:** Generated a migration `rails generate migration AddAuthorToWikiPosts author:string` and ran `rails db:migrate`. Updated `db/seeds.rb` to include the author data.

### 5. Exporting Data to CSV (`LoadError: cannot load such file -- csv`)
The `csv_index` endpoint produced a `LoadError` when trying to `require "csv"`.
- **Cause:** Starting from Ruby 3.4, the `csv` library is no longer part of the standard library by default.
- **Solution:** Added `gem "csv"` to the `Gemfile` and ran `bundle install`.

### 6. Environment Variables Integration
To support the token-based authentication (`WIKI_API_KEY`), we needed a way to manage environment variables.
- **Solution:** Added the `dotenv-rails` gem to the `Gemfile`. Also added the `fiddle` gem to resolve a dependency issue (`reline-0.6.3` missing `fiddle`), and ran `bundle install`.

## How to Run

1. **Install dependencies:**
   ```bash
   bundle install
   ```

2. **Setup Database:**
   ```bash
   rails db:setup
   rails db:seed
   ```

3. **Configure Environment Variables:**
   Create a `.env` file in the root directory and add your API key:
   ```env
   WIKI_API_KEY=your_secret_token_here
   ```

4. **Start the server:**
   ```bash
   rails server
   ```

## API Endpoints (v1)

- `GET /api/v1/wiki_posts` - List all posts (supports `?page=1&limit=10`)
- `GET /api/v1/wiki_posts/:id` - Show a specific post
- `POST /api/v1/wiki_posts` - Create a new post
- `PATCH /api/v1/wiki_posts/:id` - Update a post
- `DELETE /api/v1/wiki_posts/:id` - Delete a post
- `GET /api/v1/wiki_posts/xml` - Export all posts as XML
- `GET /api/v1/wiki_posts/csv` - Export all posts as CSV
