From: "temidaradev" <temidaradev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.6.0 -> 0.8.2
Date: Wed, 01 Jul 2026 14:42:13 +0000
Message-ID: <537448.rc3506830580@nixpkgs.nixlore.dev>
In-Reply-To: <537448.rc3506790223@nixpkgs.nixlore.dev>
References: <537448@nixpkgs.nixlore.dev> <537448.rc3506790223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537448#discussion_r3506830580
X-GitHub-Login: temidaradev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -20,28 +21,30 @@
> [...]
> +  cargoHash = "sha256-fr65eE8wFWtW/PT5ZACGMcNCo/QNo9xf39LVBQMGLVk=";
>  
>    nativeBuildInputs = [
>      pkg-config
>      cmake
>      tailwindcss_4
>      dioxus-cli
> +    git

https://github.com/user-attachments/assets/b2bfb9e0-2513-4cd9-a15a-933bdfb4de68
