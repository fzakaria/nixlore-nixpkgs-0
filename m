From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 27 Sep 2026 19:00:11 +0000
Message-ID: <545814.c5858800276@nixpkgs.nixlore.dev>
In-Reply-To: <545814@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#issuecomment-5858800276
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/freenet/freenet-core/pull/5073#issuecomment-5684851421

> Because nix is now a deployment path, the governing constraint became Ian's: a peer that does not auto-update is a liability for the network.

I think because upstream freenet fixed the nix support, and that its so unstable, it may not be a good idea to add a freenet package/module to nixpkgs.
