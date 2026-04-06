# -*- ruby -*-

require_relative '../spec_helper'

require 'did_you_mean'

require 'rspec'
require 'rubygems/datadir'

using Gem::DataDirRefinements


RSpec.describe( Gem::DataDirRefinements, "using the refinements" ) do

	it "restores the top-level datadir method" do
		expect( Gem.datadir('did_you_mean') ).
			to match( %r{did_you_mean-\d+\.\d+\.\d+/data/did_you_mean} )
	end


	it "restores the datadir method on Gem::Specifications" do
		spec = Gem.loaded_specs[ 'did_you_mean' ]
		expect( spec ).to be_a( Gem::Specification )

		expect( spec.datadir ).
			to match( %r{did_you_mean-\d+\.\d+\.\d+/data/did_you_mean} )
	end

end

