From: "ahi6" <ahi6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handheld-daemon: 4.1.10 -> 4.1.12
Date: Tue, 14 Jul 2026 17:21:13 +0000
Message-ID: <541179.rc3581187258@nixpkgs.nixlore.dev>
In-Reply-To: <541179.patch.4b7ac5b69b5a@nixpkgs.nixlore.dev>
References: <541179@nixpkgs.nixlore.dev> <541179.patch.4b7ac5b69b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541179#discussion_r3581187258
X-GitHub-Login: ahi6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix

`setuptools` is no longer a runtime dependency of handheld-daemon
