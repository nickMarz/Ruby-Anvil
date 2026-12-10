# frozen_string_literal: true

lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'anvil/version'

Gem::Specification.new do |spec|
  spec.name          = 'anvil-ruby'
  spec.version       = Anvil::VERSION
  spec.authors       = ['Nick Marazzo']
  spec.email         = ['nick.marazzo@kodehealth.com']

  spec.summary       = 'DEPRECATED: use the official ruby-anvil gem instead'
  spec.description   = <<~DESC
    DEPRECATED. This gem is no longer maintained. Anvil publishes an official
    Ruby client as the ruby-anvil gem (https://rubygems.org/gems/ruby-anvil,
    source: https://github.com/anvilco/ruby-anvil). Please switch to it.
  DESC
  spec.homepage      = 'https://github.com/nickMarz/Ruby-Anvil'
  spec.license       = 'MIT'

  spec.metadata = {
    'homepage_uri' => spec.homepage,
    'source_code_uri' => 'https://github.com/nickMarz/Ruby-Anvil',
    'changelog_uri' => 'https://github.com/nickMarz/Ruby-Anvil/blob/main/CHANGELOG.md',
    'bug_tracker_uri' => 'https://github.com/nickMarz/Ruby-Anvil/issues',
    'documentation_uri' => 'https://www.rubydoc.info/gems/anvil-ruby',
    'rubygems_mfa_required' => 'true'
  }

  spec.post_install_message = <<~MSG
    anvil-ruby is deprecated and no longer maintained.
    Use the official Anvil gem instead: gem install ruby-anvil
    https://github.com/anvilco/ruby-anvil
  MSG

  # Ruby version requirement
  spec.required_ruby_version = '>= 2.5.0'

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    `git ls-files -z`.split("\x0").reject do |f|
      f.match(%r{^(test|spec|features)/}) ||
        f.match(/^\./) ||
        f.match(/^(Gemfile|Rakefile)$/)
    end
  end
  spec.bindir        = 'exe'
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  # Minimal runtime dependencies
  # base64 was extracted from stdlib in Ruby 3.4+, but gem is backward compatible
  spec.add_dependency 'base64'

  # Development dependencies
  spec.add_development_dependency 'bundler', '>= 1.17'
  spec.add_development_dependency 'rake', '>= 10.0'
  spec.add_development_dependency 'rspec', '~> 3.12'
  spec.add_development_dependency 'rubocop', '~> 1.50'
  spec.add_development_dependency 'rubocop-rspec', '~> 2.20'
  spec.add_development_dependency 'simplecov', '~> 0.22'
  spec.add_development_dependency 'vcr', '~> 6.1'
  spec.add_development_dependency 'webmock', '~> 3.18'
  spec.add_development_dependency 'yard', '~> 0.9'

  # Optional dependency for multipart file uploads
  # Users can add this to their Gemfile if they need file upload functionality
  spec.add_development_dependency 'multipart-post', '~> 2.3'
end
