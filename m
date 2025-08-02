From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/glance.configFile AND/OR glance.extraConfig
Date: Sat, 02 Aug 2025 10:47:25 +0000
Message-ID: <426790.c3146429020@nixpkgs.nixlore.dev>
In-Reply-To: <426790@nixpkgs.nixlore.dev>
References: <426790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426790#issuecomment-3146429020
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing out of store symlinks is antithetical to NixOS' purpose as a distribution. We cannot support that.

Not wanting to convert your config files to Nix while using the only Linux distribution that requires you to convert everything to Nix is wild.
