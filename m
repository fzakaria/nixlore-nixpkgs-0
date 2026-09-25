From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Fri, 25 Sep 2026 20:27:48 +0000
Message-ID: <566932.rc4108363694@nixpkgs.nixlore.dev>
In-Reply-To: <566932.patch.0d2e39cbaf94@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev> <566932.patch.0d2e39cbaf94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4108363694
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix

nit: It [does](https://github.com/lklynet/aurral/pull/891) match upstream dockerfile now. What doesn't match is nixpkgs version vs (package metadata || dockerfile).
