# -*- ruby -*-

require 'simplecov' if ENV['COVERAGE']

require 'rspec'

require 'loggability/spechelpers'


### Mock with RSpec
RSpec.configure do |config|
	config.mock_with( :rspec ) do |mock|
		mock.syntax = :expect
	end

	config.disable_monkey_patching!
	config.example_status_persistence_file_path = "spec/.status"
	config.filter_run :focus
	config.filter_run_when_matching :focus
	if Gem::Version.new( Gem::VERSION ) < Gem::Version.new( '4.1.0' )
		config.filter_run( :pre_41 )
	end
	config.order = :random
	config.profile_examples = 5
	config.run_all_when_everything_filtered = true
	config.shared_context_metadata_behavior = :apply_to_host_groups
	# config.warnings = true
end


