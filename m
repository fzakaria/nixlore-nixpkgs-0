From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Mon, 06 Jul 2026 20:38:16 +0000
Message-ID: <531455.c4897400601@nixpkgs.nixlore.dev>
In-Reply-To: <531455@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#issuecomment-4897400601
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain too many things already.

This module needed fixes to be able to remove downstream hacks, see for example https://git.afnix.fr/afnix/infra/src/commit/329a5a41e1bdbaa87af1b9a14920c757feefb93e/services/netbox/default.nix#L25-L78 and that is what I came here to contribute.
