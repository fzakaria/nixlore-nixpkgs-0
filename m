From: "nemith" <nemith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudsmith-api: 1.8.7 -> 1.11.1
Date: Fri, 09 Jan 2026 18:51:21 +0000
Message-ID: <477246.rc2677264198@nixpkgs.nixlore.dev>
In-Reply-To: <477246.rc2675146828@nixpkgs.nixlore.dev>
References: <477246@nixpkgs.nixlore.dev> <477246.rc2675146828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477246#discussion_r2677264198
X-GitHub-Login: nemith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudsmith-cli/package.nix b/pkgs/by-name/cl/cloudsmith-cli/package.nix
> @@ -3,28 +3,18 @@
>    python3Packages,
>    fetchFromGitHub,
>  }:
> -

pretty sure that is a nixfmt thing.  I wish formatting was just enforced repo wide. Anyway removed.
