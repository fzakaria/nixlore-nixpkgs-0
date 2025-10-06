From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.104.16282 -> 1.104.36664
Date: Mon, 06 Oct 2025 17:48:41 +0000
Message-ID: <449203.c3373074267@nixpkgs.nixlore.dev>
In-Reply-To: <449203@nixpkgs.nixlore.dev>
References: <449203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449203#issuecomment-3373074267
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The hashes for other platforms in the `vscodium.nix` file will need to be updated by maintainers with access to those systems.

there's an update script for that purpose, run it with `nix-shell maintainers/scripts/update.nix --argstr package vscodium`
