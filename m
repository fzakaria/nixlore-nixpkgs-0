From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: 5.63.1 -> 5.127.0
Date: Sat, 31 Oct 2026 18:58:51 +0000
Message-ID: <572202.rc4432934157@nixpkgs.nixlore.dev>
In-Reply-To: <572202.patch.03452249578b@nixpkgs.nixlore.dev>
References: <572202@nixpkgs.nixlore.dev> <572202.patch.03452249578b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572202#discussion_r4432934157
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix

Please left here comment why exactly this platforms, but not `inherit (electron) platforms;`
