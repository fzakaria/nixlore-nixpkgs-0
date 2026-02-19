From: "billy4479" <billy4479@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qimgv: update to `1.0.3-unstable-2026-01-19`, add blur support
Date: Thu, 19 Feb 2026 22:54:06 +0000
Message-ID: <492063.rc2830548975@nixpkgs.nixlore.dev>
In-Reply-To: <492063.rc2829547685@nixpkgs.nixlore.dev>
References: <492063@nixpkgs.nixlore.dev> <492063.rc2829547685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492063#discussion_r2830548975
X-GitHub-Login: billy4479
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qi/qimgv/package.nix b/pkgs/by-name/qi/qimgv/package.nix
> @@ -12,13 +12,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "qimgv";
> -  version = "1.0.3-unstable-2024-10-11";
> +  version = "1.0.3-unstable-2025-07-21";

Definitely wrong, sorry about that! I got confused with another commit I was testing. I will fix it tomorrow, sorry for the mistake
