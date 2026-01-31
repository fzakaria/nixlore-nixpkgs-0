From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Sat, 31 Jan 2026 14:22:08 +0000
Message-ID: <456521.rc2749615056@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc2749556906@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc2749556906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2749615056
X-GitHub-Login: PadowYT2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/pterodactyl-panel/package.nix b/pkgs/by-name/pt/pterodactyl-panel/package.nix

I honestly forgot about this, as I switched to `lib.mkPackageOption` removing the override but i just noticed that I accidentally reverted that change
