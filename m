From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: nix-tree
Date: Wed, 19 Aug 2026 23:42:30 +0000
Message-ID: <554305.c5349339937@nixpkgs.nixlore.dev>
In-Reply-To: <554305@nixpkgs.nixlore.dev>
References: <554305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554305#issuecomment-5349339937
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok with `justStaticExecutables` it is actually reproducible with ghc912, so i think this should just be punted to when that becoming default gets merged

https://github.com/NixOS/nixpkgs/pull/521260
