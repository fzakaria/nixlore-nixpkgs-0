From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: 1.64.1 -> 1.73.0
Date: Mon, 11 Aug 2025 22:30:57 +0000
Message-ID: <432850.rc2268152682@nixpkgs.nixlore.dev>
In-Reply-To: <432850.rc2268151115@nixpkgs.nixlore.dev>
References: <432850@nixpkgs.nixlore.dev> <432850.rc2268151115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432850#discussion_r2268152682
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/process-compose/package.nix b/pkgs/by-name/pr/process-compose/package.nix
> @@ -11,13 +10,13 @@ let
> [...]
> +  version = "1.73.0";
>  
>    src = fetchFromGitHub {
>      owner = "F1bonacc1";
>      repo = "process-compose";
>      tag = "v${version}";
> -    hash = "sha256-qv/fVfuQD7Nan5Nn1RkwXoGZuPYSRWQaojEn6MCF9BQ=";
> +    hash = "sha256-oqScez+Ms01/TyGo3HmhtEgofIbpLqQtEyQH6kxVGrw=";

hmm, hash changed, strange
