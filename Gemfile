# frozen_string_literal: true

source "https://rubygems.org"

ruby RUBY_VERSION

DECIDIM_VERSION = "0.32.3"

gem "decidim", DECIDIM_VERSION
# gem "decidim-conferences", DECIDIM_VERSION
# gem "decidim-design", DECIDIM_VERSION
# gem "decidim-elections", DECIDIM_VERSION
# gem "decidim-initiatives", DECIDIM_VERSION
gem "decidim-templates", DECIDIM_VERSION

# no release/0.32-stable yet: main is the 0.32 line (0.15.x, not on RubyGems yet)
gem "decidim-decidim_awesome", git: "https://github.com/decidim-ice/decidim-module-decidim_awesome", branch: "main"
# no release/0.32-stable: main is the 0.32 line (release/0.31-stable is 0.31)
gem "decidim-term_customizer", git: "https://github.com/openpoke/decidim-module-term_customizer.git", branch: "main"
gem "decidim-ub", git: "https://github.com/Platoniq/decidim-module-ub", branch: "release/0.32-stable"

gem "bootsnap", "~> 1.3"

gem "puma", ">= 6.3.1"
gem "rack-attack", "~> 6.7"

gem "wicked_pdf", "~> 2.1"

group :development, :test do
  gem "byebug", "~> 11.0", platform: :mri

  gem "brakeman", "~> 5.4"
  gem "decidim-dev", DECIDIM_VERSION
  gem "mdl"
  gem "net-imap", "~> 0.2.3"
  gem "net-pop", "~> 0.1.1"
  gem "net-smtp", "~> 0.5.0"
end

group :development do
  gem "letter_opener_web", "~> 2.0"
  gem "listen", "~> 3.1"
  gem "web-console", "~> 4.2"

  gem "capistrano", "~> 3.18"
  gem "capistrano-bundler"
  gem "capistrano-passenger"
  gem "capistrano-rails", "~> 1.6"
  gem "capistrano-rails-console"
  gem "capistrano-rbenv"
  gem "capistrano-sidekiq"
end

group :production do
  gem "appsignal"
  gem "aws-sdk-s3", require: false
  gem "figaro", "~> 1.2"
  gem "passenger"
  gem "sidekiq"
  # Sidekiq 7.3 calls ConnectionPool::TimedStack#pop with a positional timeout;
  # connection_pool 3 only takes `timeout:`, so the scheduler thread dies at
  # start and delayed jobs and retries never run. Sidekiq >= 8.0.9 supports 3.0.
  gem "connection_pool", "< 3"
end
