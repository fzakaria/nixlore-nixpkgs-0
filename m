From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] brave,brave-beta,brave-nightly,brave-origin-beta,brave-origin-nightly: share builder, init 1.90.114, 1.91.111, 1.91.110, 1.91.111
Date: Sat, 20 Jun 2026 09:29:19 +0000
Message-ID: <513143.c4757164630@nixpkgs.nixlore.dev>
In-Reply-To: <513143@nixpkgs.nixlore.dev>
References: <513143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143#issuecomment-4757164630
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @buckley310 I'm relatively new to Nix, but that was one of the first things I wondered about, why there was no beta variant (as I use it usually on my non nix machines). So just speaking from my perspective, I would appreciate these packages (inkl. beta & nightly builds) (just to give it some voice, as no one so far spoke for these packages)

I doubt we can keep up with the rapid pace of nightly/beta updates here in nixpkgs. 
It’s probably better to keep these kinds of packages in a separate flake/repository.
