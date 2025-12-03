From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lasuite-docs{-frontend,-collaboration-server}: 3.6.0 -> 4.0.0, lasuite-docs: 3.9.0 -> 4.0.0
Date: Wed, 03 Dec 2025 00:27:44 +0000
Message-ID: <467305.rc2583205707@nixpkgs.nixlore.dev>
In-Reply-To: <467305.patch.25351f099254@nixpkgs.nixlore.dev>
References: <467305@nixpkgs.nixlore.dev> <467305.patch.25351f099254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467305#discussion_r2583205707
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-docs-frontend/package.nix b/pkgs/by-name/la/lasuite-docs-frontend/package.nix

Why doesn't this inherit src and offlineCache from lasuite-docs-collaboration-server?
