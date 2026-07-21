From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Tue, 21 Jul 2026 14:07:59 +0000
Message-ID: <544033.rc3622836416@nixpkgs.nixlore.dev>
In-Reply-To: <544033.rc3620098074@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev> <544033.rc3620098074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#discussion_r3622836416
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix

I understand. What is your alternative? Currently (before this PR), the user have to manually find each backend executable from their nix store and give the absolute paths to Cantor.
