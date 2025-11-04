From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] getdp: 3.6.0 -> 3.6.0-unstable-2025-10-25, gmsh: 4.14.0 -> 4.15.0, adopt
Date: Tue, 04 Nov 2025 21:17:22 +0000
Message-ID: <458308.c3488046324@nixpkgs.nixlore.dev>
In-Reply-To: <458308@nixpkgs.nixlore.dev>
References: <458308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458308#issuecomment-3488046324
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we mark it broken until 4.0 is released and someone really use it. It's more import to test the functionality than pass the build.
> 
> 
> 
> or roll back to stable 3.5 and substitute cmake minimal version required.

I'm not familiar with the package yet, I fixed this along with a bunch of other packages. I noticed the bot updated it to 3.6 but no source was available, so I updated to latest from current repository. 

Since you are familiar with the package, do you have interest in co-maintaining it? 

Give me more context please so I can do more testing to see if a rollback is needed.
