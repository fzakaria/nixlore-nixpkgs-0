From: "kahrkunne" <kahrkunne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild boot --flake fails in systemd.unit=rescue.target, but manual switch-to-configuration boot works
Date: Wed, 22 Apr 2026 09:23:57 +0000
Message-ID: <495490.c4295059789@nixpkgs.nixlore.dev>
In-Reply-To: <495490@nixpkgs.nixlore.dev>
References: <495490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495490#issuecomment-4295059789
X-GitHub-Login: kahrkunne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just chiming in because I encountered the same issue after having fat fingered an fstab entry. I would suggest this be at least documented and warned about in the output.
