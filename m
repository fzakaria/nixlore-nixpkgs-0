From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Sun, 09 Aug 2026 08:01:15 +0000
Message-ID: <538223.rc3743103645@nixpkgs.nixlore.dev>
In-Reply-To: <538223.patch.334f97463d98@nixpkgs.nixlore.dev>
References: <538223@nixpkgs.nixlore.dev> <538223.patch.334f97463d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538223#discussion_r3743103645
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix

why removing instead of using a multi-output derivation + `outputsToInstall`?
