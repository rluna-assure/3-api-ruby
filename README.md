# Rails API - Wiki Posts

This is a Ruby on Rails API application.

## Recent Updates & Fixes

Here is a log of the recent troubleshooting and setup steps we performed to get the `Api::V1::WikiPostsController#index` endpoint working:

### 1. Database Migration Fix (`no such table: wiki_posts`)
When hitting the endpoint `http://127.0.0.1:3000/api/v1/wiki_posts`, we encountered an `SQLite3::SQLException` because the `wiki_posts` table did not exist. 
- **Solution:** We generated a migration to create the `wiki_posts` table with `title` (string) and `content` (text) columns, and then ran `rails db:migrate`.

### 2. Naming Convention Fix (`uninitialized constant`)
After fixing the database table, we encountered a `NameError: uninitialized constant Api::V1::WikiPostsController::WikiPost`.
- **Cause:** In Rails, model class names are singular (`WikiPost`), so the file name must also be singular (`wiki_post.rb`). The file was incorrectly named `wiki_posts.rb`.
- **Solution:** We renamed `app/models/wiki_posts.rb` to `app/models/wiki_post.rb` so Rails could correctly autoload the model.

### 3. Database Seeding
To test the API endpoint properly, we needed some initial data.
- **Solution:** We updated `db/seeds.rb` to create three sample `WikiPost` records and executed `rails db:seed` to populate the database.

### 4. Adding the `author` Field
We needed to add an `author` field to our `WikiPost` model.
- **Solution:** We generated a new migration with `rails generate migration AddAuthorToWikiPosts author:string` and ran `rails db:migrate`. 
- **Seeding:** We updated `db/seeds.rb` to clear old records (`WikiPost.destroy_all`) and include an `author` for each of our seed records, then re-ran `rails db:seed`.

Now, a `GET` request to `http://127.0.0.1:3000/api/v1/wiki_posts` successfully returns the seeded data (including the `author`) in JSON format!

### 5. Exporting Data to CSV (`LoadError: cannot load such file -- csv`)
We created a new endpoint to export all `WikiPost` records as a `.csv` file (`csv_index`). However, calling it produced a `LoadError` when trying to `require "csv"`.
- **Cause:** Starting from Ruby 3.4, the `csv` library is no longer part of the standard library by default; it was extracted into a bundled gem.
- **Solution:** We added `gem "csv"` to the `Gemfile` and ran `bundle install`.
- **Implementation Note:** The controller correctly uses `CSV.generate` and `send_data` to return the CSV stream. Now `http://127.0.0.1:3000/api/v1/wiki_posts/csv` downloads the records perfectly!

---

*This README will continue to be updated as the application grows.*
