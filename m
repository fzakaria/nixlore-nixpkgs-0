From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: 1.0.3 -> 1.0.4
Date: Wed, 25 Nov 2026 20:13:24 +0000
Message-ID: <593220.rc4700314988@nixpkgs.nixlore.dev>
In-Reply-To: <593220.rc4699726759@nixpkgs.nixlore.dev>
References: <593220@nixpkgs.nixlore.dev> <593220.rc4699726759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593220#discussion_r4700314988
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix

I’d just keep the nixos module’s definition, at least until upstream explicitly recommends using it verbatim (right now it’s just “an example”)
