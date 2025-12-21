From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove remaining 'with [a-zA-Z]*lib;' from pkgs
Date: Sun, 21 Dec 2025 20:01:44 +0000
Message-ID: <473062.rc2638070842@nixpkgs.nixlore.dev>
In-Reply-To: <473062.patch.c539fa85e319@nixpkgs.nixlore.dev>
References: <473062@nixpkgs.nixlore.dev> <473062.patch.c539fa85e319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473062#discussion_r2638070842
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/ly/deps.nix b/pkgs/by-name/ly/ly/deps.nix

This file was also auto-generated at some point, but it doesn't look like there's an update script recreating that, so should persist.
