From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Wed, 29 Jul 2026 18:37:53 +0000
Message-ID: <530025.c5122038237@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#issuecomment-5122038237
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Oh and I just noticed, please remove changes in pkgs/top-level/python-packages.nix. We moved to a package set recently and the netbox plugin entries in python3Packages are deprecated and will be removed soon.
> > 
> > 
> > Removed.
> 
> seams to be in the pr again 🤔

That should be fixed again.
