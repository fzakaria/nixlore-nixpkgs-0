From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: use lib.meta.availableOn instead of meta.available
Date: Sun, 21 Jun 2026 23:07:25 +0000
Message-ID: <532455.rc3449197788@nixpkgs.nixlore.dev>
In-Reply-To: <532455.rc3432006853@nixpkgs.nixlore.dev>
References: <532455@nixpkgs.nixlore.dev> <532455.rc3432006853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532455#discussion_r3449197788
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix

that's up to the preferences of the maintainer. One blocks the build, the other is a sanity test only run by ofborg
