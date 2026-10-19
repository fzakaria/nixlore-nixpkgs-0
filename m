From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior{2,3}: misc small changes
Date: Mon, 19 Oct 2026 16:43:52 +0000
Message-ID: <575978.rc4316395081@nixpkgs.nixlore.dev>
In-Reply-To: <575978.rc4314006480@nixpkgs.nixlore.dev>
References: <575978@nixpkgs.nixlore.dev> <575978.rc4314006480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575978#discussion_r4316395081
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
> @@ -132,6 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
>        mlaradji
>        doronbehar
>        Necior
> +      me-and

At the moment, yes; I'm using v3 for my day job, and v2 at home. I've been using Taskwarrior for several years, v3 wasn't performant enough when it first came out, and I've yet to work out migrating my personal tasks and sync setup to v3...
