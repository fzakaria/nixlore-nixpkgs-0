From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matter-server: migrate to compatibility layer for matterjs-server
Date: Mon, 21 Sep 2026 13:19:46 +0000
Message-ID: <565383.rc4062489913@nixpkgs.nixlore.dev>
In-Reply-To: <565383.rc4060013419@nixpkgs.nixlore.dev>
References: <565383@nixpkgs.nixlore.dev> <565383.rc4060013419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565383#discussion_r4062489913
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matter-server.nix b/nixos/tests/matter-server.nix

I believe this tests the `services.matter-server` module works, which continues to be relevant regardless of the underlying implementation.
