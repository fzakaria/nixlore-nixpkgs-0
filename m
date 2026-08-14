From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] net-tools: enable strictDeps, enable structuredAttrs, modernize
Date: Fri, 14 Aug 2026 20:35:16 +0000
Message-ID: <551975.rc3787003375@nixpkgs.nixlore.dev>
In-Reply-To: <551975.patch.a66df804a468@nixpkgs.nixlore.dev>
References: <551975@nixpkgs.nixlore.dev> <551975.patch.a66df804a468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551975#discussion_r3787003375
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix

I personally really don't like this pattern of guessing an executable name. Not a blocker tho.
