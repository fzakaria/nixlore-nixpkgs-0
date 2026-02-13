From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serverpod_cli: init at 3.3.1
Date: Fri, 13 Feb 2026 15:40:51 +0000
Message-ID: <487828.rc2804839297@nixpkgs.nixlore.dev>
In-Reply-To: <487828.rc2804477839@nixpkgs.nixlore.dev>
References: <487828@nixpkgs.nixlore.dev> <487828.rc2804477839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487828#discussion_r2804839297
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serverpod_cli/package.nix b/pkgs/by-name/se/serverpod_cli/package.nix

No. `buildDartApplication` does not support `finalAttrs`. Do not apply this review.
