From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move to by-name part 1
Date: Fri, 01 Aug 2025 09:35:51 +0000
Message-ID: <427524.rc2247462044@nixpkgs.nixlore.dev>
In-Reply-To: <427524.rc2247437409@nixpkgs.nixlore.dev>
References: <427524@nixpkgs.nixlore.dev> <427524.rc2247437409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427524#discussion_r2247462044
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weka/package.nix b/pkgs/by-name/we/weka/package.nix
> @@ -2,7 +2,7 @@
>    lib,
>    stdenv,
>    fetchurl,
> -  jre,
> +  openjdk11,

It's fine.

https://github.com/user-attachments/assets/2f71a8e9-e9fb-43bf-92b3-566df9486e69
