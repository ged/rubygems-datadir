# -*- ruby -*-

# A Refinement for restoring the `datadir` accessor to Gem::Specification, which
# was deprecated and removed for seemingly no reason.
module Gem::DataDirRefinements

	# Package version
	VERSION = '0.0.1'


	refine ::Gem.singleton_class do

		def datadir( gem_name )
			spec = @loaded_specs[ gem_name ]
			return nil if spec.nil?
			return spec.datadir
		end

	end


	refine ::Gem::Specification do

		def datadir
			base = self.gems_dir
			path = File.join( base, self.full_name, "data", self.name )
			return File.expand_path( path )
		end

	end

end # module Gem::DataDirRefinements

