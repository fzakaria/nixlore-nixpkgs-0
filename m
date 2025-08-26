From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc: cannot satisfy -package-id base-4.19.2.0-32b8
Date: Tue, 26 Aug 2025 16:41:45 +0000
Message-ID: <437144.c3224947156@nixpkgs.nixlore.dev>
In-Reply-To: <437144@nixpkgs.nixlore.dev>
References: <437144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437144#issuecomment-3224947156
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird indeed! Before reporting this, I did a `sudo nix-channel --update` and `sudo nixos-rebuild switch --upgrade` and even rebooted, but the problem persists.
