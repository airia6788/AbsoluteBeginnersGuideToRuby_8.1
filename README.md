$ rails g controller post index 

$ rails g model Post title 
$ rails db:migrate 
$ rails c
> post = Post.new 
    => #<Post:0x00000001289f4470 id: nil, title: nil, created_at: nil, updated_at: nil>
> post.title = "Hello, world" 
    => "hello world!"
> post 
    => #<Post:0x00000001289f4470 id: nil, title: "hello world!", created_at: nil, updated_at: nil>
> post.save 
    Post Create (1.7ms)  INSERT INTO "posts" ("title", "created_at", "updated_at") VALUES ('hello world!', '2026-04-14 13:03:35.669760', '2026-04-14 13:03:35.669760') RETURNING "id" /*application='Absolute'*/
> post
    => #<Post:0x00000001289f4470 id: 1, title: "hello world!", created_at: "2026-04-14 13:03:35.669760000 +0000", updated_at: "2026-04-14 13:03:35.669760000 +0000"> 
> reload 
> ctrl + d

> post = Post.find(1)
    Post Load (0.1ms)  SELECT "posts".* FROM "posts" WHERE "posts"."id" = 1 LIMIT 1 /*application='Absolute'*/
    => #<Post:0x00000001289f4470 id: 1, title: "hello world!", created_at: "2026-04-14 13:03:35.669760000 +0000", updated_at: "2026-04-14 13:03:35.669760000 +0000">
> post 
    => #<Post:0x0000000127a7e568 id: 1, title: "hello world!", created_at: "2026-04-14 13:03:35.669760000 +0000", updated_at: "2026-04-14 13:03:35.669760000 +0000"> 

> post2
    (absolute):3:in `<main>': undefined local variable or method `post2' for main (NameError)
> post2 = Post.first 
     Post Load (0.3ms)  SELECT "posts".* FROM "posts" ORDER BY "posts"."id" ASC LIMIT 1 /*application='Absolute'*/
    => #<Post:0x00000001279dac88 id: 1, title: "hello world!", created_at: "2026-04-14 13:03:35.669760000 +0000", updated_at: "2026-04-14 13:03:35.669760000 +0000">
> post2
    => #<Post:0x00000001279dac88 id: 1, title: "hello world!", created_at: "2026-04-14 13:03:35.669760000 +0000", updated_at: "2026-04-14 13:03:35.669760000 +0000">
> post3 = Post.last 
    Post Load (2.0ms)  SELECT "posts".* FROM "posts" ORDER BY "posts"."id" DESC LIMIT 1 /*application='Absolute'*/
    => #<Post:0x000000012819bf58 id: 1, title: "hello world!", created_at: "2026-04-14 13:03:35.669760000 +0000", updated_at: "2026-04-14 13:03:35.669760000 +0000">
> post
    => #<Post:0x0000000127a7e568 id: 1, title: "hello world!", created_at: "2026-04-14 13:03:35.669760000 +0000", updated_at: "2026-04-14 13:03:35.669760000 +0000">
> post.title = "Test2" 
    => "Test2"
> post.title
    => "Test2"
> post.save 
    TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='Absolute'*/
    Post Update (2.9ms)  UPDATE "posts" SET "title" = 'Test2', "updated_at" = '2026-04-14 13:23:19.017726' WHERE "posts"."id" = 1 /*application='Absolute'*/
    TRANSACTION (0.6ms)  COMMIT TRANSACTION /*application='Absolute'*/
    => true
absoute(dev):011> post.update(title: "Hello, World!")
    TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='Absolute'*/
    Post Update (1.8ms)  UPDATE "posts" SET "title" = 'Hello, World!', "updated_at" = '2026-04-14 13:26:14.811827' WHERE "posts"."id" = 1 /*application='Absolute'*/
    TRANSACTION (0.6ms)  COMMIT TRANSACTION /*application='Absolute'*/
    => true
absolute(dev):012> 
-----------------------------------
$ rails g migration AddBodyToPost body:text 
    invoke  active_record  | 모듈을 호출(Invoke)함
     create    db/migrate/20260414132954_add_body_to_post.rb
$ rails db:migrate 
$ bin/dev
> posts_controller.rb 
    def show 
        @post = Post.find(params[:id])
    end 
$ test case enter 
    Started POST "/posts" for 127.0.0.1 at 2026-04-15 16:07:00 +0900
    Processing by PostsController#create as TURBO_STREAM
    Parameters: {"authenticity_token"=>"[FILTERED]", "title"=>"test", "body"=>"case\n", "commit"=>"Create Post"}
    No template found for PostsController#create, rendering head :no_content
    Completed 204 No Content in 5ms (ActiveRecord: 0.0ms (0 queries, 0 cached) | GC: 0.0ms)
    Done in 12ms

$ rails g scaffold blog title 
$ rails g action_text:install 
> models > blog.rb    
    class Blog < ApplicationRecord
        has_rich_text :body 
    end
















# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...
