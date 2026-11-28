# frozen_string_literal: true

Gem::Specification.new do |s|
  s.name = 'deal-win-rate-report'
  s.version = '1.0.0'
  s.summary = 'Win rate by segment from closed deals, with a 95 percent range'
  s.description = 'Ruby CLI and library: win rate (won / won + lost) overall and by segment from a deals CSV, with a 95 percent Wilson interval so small samples are not read as trends.'
  s.authors = ['OneGTMLab']
  s.email = ['account@onegtmlab.dev']
  s.homepage = 'https://www.onegtmlab.dev/glossary/sales-win-rate'
  s.license = 'MIT'
  s.required_ruby_version = '>= 2.7'
  s.files = Dir['lib/**/*.rb', 'bin/*', 'README.md', 'LICENSE']
  s.bindir = 'bin'
  s.executables = ['deal-win-rate-report']
  s.metadata = {
    'homepage_uri' => 'https://www.onegtmlab.dev/glossary/sales-win-rate',
    'source_code_uri' => 'https://github.com/jaizendra-netizen/deal-win-rate-report',
    'documentation_uri' => 'https://www.onegtmlab.dev/glossary/sales-win-rate'
  }
end
