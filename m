From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-tools: propagate config to derived images with `buildImage`
Date: Sat, 14 Nov 2026 13:19:27 +0000
Message-ID: <588170.c6877875369@nixpkgs.nixlore.dev>
In-Reply-To: <588170@nixpkgs.nixlore.dev>
References: <588170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588170#issuecomment-6877875369
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't decide if this is a breaking change or not; please shout if you have an opinion.

I put the test case in its own file because `tests/docker-tools.nix` feels too big for me already, but my mind can be changed.
