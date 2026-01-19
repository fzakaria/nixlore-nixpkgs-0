From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-gtk: drop support for gtk2
Date: Mon, 19 Jan 2026 03:17:21 +0000
Message-ID: <456772.rc2703087133@nixpkgs.nixlore.dev>
In-Reply-To: <456772.patch.b3b5e4e314d2@nixpkgs.nixlore.dev>
References: <456772@nixpkgs.nixlore.dev> <456772.patch.b3b5e4e314d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456772#discussion_r2703087133
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix

This line should also be removed if gtk2 support is dropped.
