From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus-lts: 7.0.1 -> 7.0.2
Date: Mon, 19 Oct 2026 12:28:15 +0000
Message-ID: <574882.rc4313799042@nixpkgs.nixlore.dev>
In-Reply-To: <574882.rc4313536021@nixpkgs.nixlore.dev>
References: <574882@nixpkgs.nixlore.dev> <574882.rc4313536021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574882#discussion_r4313799042
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus/client.nix b/pkgs/by-name/in/incus/client.nix
> @@ -9,11 +9,11 @@
>    lib,
>    buildGoModule,
>    installShellFiles,
> -  fetchpatch2,

Thanks, fixed that. 🙈
