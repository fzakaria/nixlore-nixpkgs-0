From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 14:06:17 +0000
Message-ID: <545814.c5083817953@nixpkgs.nixlore.dev>
In-Reply-To: <545814@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#issuecomment-5083817953
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because Freenet updates extremely often (the version was bumped 3x yesterday) we may actually want to ship an auto-update option that would bypass the nix build. I’m not sure what the nixpkgs policy on that is though.
