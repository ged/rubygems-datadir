# rubygems-datadir

home
: https://sr.ht/~ged/rubygems-datadir

code
: https://hg.sr.ht/~ged/rubygems-datadir

github
: https://github.com/ged/rubygems-datadir

docs
: https://deveiate.org/code/rubygems-datadir


## Description

Restores Rubygems datadirs. This is a set of refinements that restore the "datadir" functionality of Rubygems, which was deprecated and slated for removal in an upcoming (minor) version.

I use this functionality extensively in a number of my gems, as [do a number of other Ruby projects](https://github.com/search?q=Gem.datadir+language%3Aruby&type=code), so I'm a bit baffled as to why it was deprecated, but that's the beauty of Ruby I suppose; you can always just add it back where you need it.

### Usage

This gem contains refinements that restore the removed functionality, so to keep your code from breaking, just add the following to any files that use that API:

    require 'rubygems/datadir'
    using Gem::DataDirRefinements

This restores both `Gem.datadir` and `Gem::Specification#datadir`.


## Prerequisites

* Ruby


## Installation

    $ gem install rubygems-datadir


## Contributing

You can check out the current development source with Mercurial via its
[project page](https://hg.sr.ht/~ged/rubygems-datadir). Or if you prefer Git, via
[its Github mirror](https://github.com/ged/rubygems-datadir).

After checking out the source, run:

    $ rake setup

This task will install dependencies, and do any other necessary setup for development.


## Authors

- Michael Granger <ged@faeriemud.org>


## License

Copyright (c) 2026, Michael Granger
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

* Redistributions of source code must retain the above copyright notice,
  this list of conditions and the following disclaimer.

* Redistributions in binary form must reproduce the above copyright notice,
  this list of conditions and the following disclaimer in the documentation
  and/or other materials provided with the distribution.

* Neither the name of the author/s, nor the names of the project's
  contributors may be used to endorse or promote products derived from this
  software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE
FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.


