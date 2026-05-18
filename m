From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] furmark: 2.3.0.0 -> 2.10.2
Date: Mon, 18 May 2026 04:30:08 +0000
Message-ID: <518580.rc3256355378@nixpkgs.nixlore.dev>
In-Reply-To: <518580.patch.5d6fde1c8f57@nixpkgs.nixlore.dev>
References: <518580@nixpkgs.nixlore.dev> <518580.patch.5d6fde1c8f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518580#discussion_r3256355378
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
> @@ -18,38 +19,45 @@ let
>    description = "OpenGL and Vulkan Benchmark and Stress Test";
>  
>    versions = {
> -    "x86_64-linux" = "2.3.0.0";
> -    "aarch64-linux" = "2.3.0.0";
> +    "x86_64-linux" = "2.10.2";
> +    "aarch64-linux" = "2.10.1";
>      "i686-linux" = "2.0.16";

Do we have an update for this as well?
