source "https://rubygems.org"


gem "rails", "~> 8.1.2"

gem "propshaft"

# gem "sprockets-rails"
# gem "sassc-rails"

# gem "sqlite3", ">= 2.1"
gem "pg", "~> 1.5"

gem "puma", ">= 5.0"

gem "importmap-rails"

gem "turbo-rails"

gem "stimulus-rails"

gem "ransack"

gem "jbuilder"


gem "tzinfo-data", platforms: %i[ windows jruby ]


gem "solid_cache"
gem "solid_queue"
gem "solid_cable"


gem "bootsnap", require: false

# My custom Gems
gem "devise", "~> 5.0"
  gem "followability", github: "nejdetkadir/followability", branch: "main"

 # gem "rails_admin", "~> 3.0"
 gem "administrate"
# gem "pagy"



gem "kamal", require: false


gem "thruster", require: false


gem "image_processing", "~> 1.2"

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"


  gem "bundler-audit", require: false


  gem "brakeman", require: false


  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end
