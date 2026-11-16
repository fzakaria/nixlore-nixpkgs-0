From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clight: settings not representable
Date: Mon, 16 Nov 2026 03:50:35 +0000
Message-ID: <588808.c6906759145@nixpkgs.nixlore.dev>
In-Reply-To: <588808@nixpkgs.nixlore.dev>
References: <588808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588808#issuecomment-6906759145
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably this should just use [`pkgs.formats.libconfig`](https://nixos.org/manual/nixos/stable/#sec-settings-nix-representable).
