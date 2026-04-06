# -*- ruby -*-

require_relative '../spec_helper'

require 'did_you_mean'

require 'rspec'
require 'rubygems/datadir'


RSpec.describe( Gem::DataDirRefinements, "without using the refinements" ) do

	it "doesn't affect the Gem namespace" do
		expect {
			Gem.datadir( 'did_you_mean' )
		}.to raise_error( NoMethodError, /undefined method/i )
	end


	it "doesn't affect the Gem::Specification namespace", if: :pre_41 do
		spec = Gem.loaded_specs[ 'did_you_mean' ]
		expect( spec ).to be_a( Gem::Specification )
		expect {
			spec.datadir
		}.to output( /deprecated/i ).to_stderr
	end


	it "doesn't affect the Gem::Specification namespace", unless: :pre_41 do
		spec = Gem.loaded_specs[ 'did_you_mean' ]
		expect( spec ).to be_a( Gem::Specification )
		expect {
			spec.datadir
		}.to raise_error( NoMethodError, /undefined method/i )
	end

end

