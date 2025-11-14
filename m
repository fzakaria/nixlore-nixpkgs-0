From: "sini" <sini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: gnome-shell 49.1 fails to build due to broken patch (shell_remove_dark_mode.patch)
Date: Fri, 14 Nov 2025 22:47:20 +0000
Message-ID: <461564.c3534955383@nixpkgs.nixlore.dev>
In-Reply-To: <461564@nixpkgs.nixlore.dev>
References: <461564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461564#issuecomment-3534955383
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is actually in nix-community/stylix ; not nixpkgs: https://github.com/nix-community/stylix/blob/647bb8dd96a206a1b79c4fd714affc88b409e10b/modules/gnome/nixos.nix#L50
