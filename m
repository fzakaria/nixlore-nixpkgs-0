From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tracking] build-support: coqPackages modernization
Date: Sat, 30 Aug 2025 18:21:50 +0000
Message-ID: <436776.c3239442156@nixpkgs.nixlore.dev>
In-Reply-To: <436776@nixpkgs.nixlore.dev>
References: <436776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436776#issuecomment-3239442156
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About [88 files (maybe more)](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+lang%3ANix+mkCoqDerivation+%2Frelease.*.sha256+%3D%2F&type=code) needs to be updated. Also, apparently `mkRocqDerivation` packaging infrastructure is inherited from `mkCoqDerivation`, so those need to be changed as well...
