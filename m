From: "u2x1" <u2x1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added nixpkg for the Brother DCP-T730DW printer.
Date: Wed, 05 Nov 2025 12:12:52 +0000
Message-ID: <450466.c3490876549@nixpkgs.nixlore.dev>
In-Reply-To: <450466@nixpkgs.nixlore.dev>
References: <450466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450466#issuecomment-3490876549
X-GitHub-Login: u2x1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've also noticed the package is pretty much identical to [cups-brother-dcpt725dw](https://github.com/NixOS/nixpkgs/blob/d7557d6903a6c732056843e16ed4326e7d77acb4/pkgs/by-name/cu/cups-brother-dcpt725dw/package.nix), which makes me think it'd probably make more sense to merge the two (e.g. into `cups-brother-dcpt7xx`) and add [an alias](https://github.com/NixOS/nixpkgs/blob/7dee4d6f2017e72225acc08882cd0cf4b8356036/pkgs/top-level/aliases.nix) for the old one.
> 
> cc @u2x1, thoughts?

i agree. sounds good
