From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 14.0.1 -> 15.0.0
Date: Sat, 21 Feb 2026 14:04:05 +0000
Message-ID: <492500.rc2836213301@nixpkgs.nixlore.dev>
In-Reply-To: <492500.patch.47f1a758a1b3@nixpkgs.nixlore.dev>
References: <492500@nixpkgs.nixlore.dev> <492500.patch.47f1a758a1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492500#discussion_r2836213301
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weston/package.nix b/pkgs/by-name/we/weston/package.nix

Shouldn't we disable this by default now, given that enabling it produces a warning?
