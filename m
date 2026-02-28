From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata.services.default: init
Date: Sat, 28 Feb 2026 14:02:46 +0000
Message-ID: <494052.c3977208899@nixpkgs.nixlore.dev>
In-Reply-To: <494052@nixpkgs.nixlore.dev>
References: <494052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494052#issuecomment-3977208899
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This could be very useful for nix-darwin and home-manager to abstract away some of the surfaces

That would still be an abstraction with major behavioral differences given all the additional stuff that's being implemented for the systemd service and missing on other service managers.
