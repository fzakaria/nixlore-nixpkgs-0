From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mender-artifact: init at 4.2.0
Date: Sat, 14 Feb 2026 10:42:04 +0000
Message-ID: <482741.rc2807332286@nixpkgs.nixlore.dev>
In-Reply-To: <482741.patch.3661a3754177@nixpkgs.nixlore.dev>
References: <482741@nixpkgs.nixlore.dev> <482741.patch.3661a3754177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482741#discussion_r2807332286
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mender-artifact/package.nix b/pkgs/by-name/me/mender-artifact/package.nix

Can you put a comment explaning why `doCheck=false;` ?
