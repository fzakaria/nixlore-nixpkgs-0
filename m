From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fish: 4.1.2 -> 4.2.0
Date: Thu, 13 Nov 2025 14:35:03 +0000
Message-ID: <460330.rc2523715368@nixpkgs.nixlore.dev>
In-Reply-To: <460330.rc2520303434@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev> <460330.rc2520303434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330#discussion_r2523715368
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix

Ahh, so we need to move these to before we build? Or probably in both places for now.
