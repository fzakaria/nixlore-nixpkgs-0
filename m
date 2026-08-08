From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grimmory: init at 3.3.0, nixos/grimmory: init module, nixos/tests/grimmory: init tests
Date: Sat, 08 Aug 2026 13:36:19 +0000
Message-ID: <540077.c5226338636@nixpkgs.nixlore.dev>
In-Reply-To: <540077@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077#issuecomment-5226338636
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think adding support for the `nix-update` script to ease automating the hash updates would help future maintenance, see: https://github.com/kraftnix/nixpkgs/blob/078a9957c8a37aa03484aa566ec051241f217878/pkgs/by-name/gr/grimmory/package.nix#L141-L145
