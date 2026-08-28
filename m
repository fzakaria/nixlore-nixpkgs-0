From: "nyakase" <nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.melondsds: 0-unstable-2026-03-03 -> 0-unstable-2026-08-22
Date: Fri, 28 Aug 2026 12:31:33 +0000
Message-ID: <521938.rc3880580774@nixpkgs.nixlore.dev>
In-Reply-To: <521938.patch.d39a98a85080@nixpkgs.nixlore.dev>
References: <521938@nixpkgs.nixlore.dev> <521938.patch.d39a98a85080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521938#discussion_r3880580774
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/melondsds.nix b/pkgs/applications/emulators/libretro/cores/melondsds.nix

Should this be `gitUpdater` since upstream is making releases again? (https://github.com/JesseTG/melonds-ds/releases/tag/v1.3.0, https://github.com/JesseTG/melonds-ds/releases/tag/v1.3.1)
