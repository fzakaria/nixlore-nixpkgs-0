From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC Beta 2
Date: Fri, 17 Oct 2025 04:46:05 +0000
Message-ID: <452317.rc2438360945@nixpkgs.nixlore.dev>
In-Reply-To: <452317.rc2436765300@nixpkgs.nixlore.dev>
References: <452317@nixpkgs.nixlore.dev> <452317.rc2436765300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452317#discussion_r2438360945
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-randr/package.nix b/pkgs/by-name/co/cosmic-randr/package.nix
> @@ -12,7 +12,7 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "cosmic-randr";
> -  version = "1.0.0-beta.1.1";
> +  version = "1.0.0-beta.2";

Yeah, some packages haven't changed but there are new tags for consistency reasons.
