From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot3: 3.6 -> 3.6.2
Date: Sun, 18 Jan 2026 18:15:42 +0000
Message-ID: <480915.rc2702615714@nixpkgs.nixlore.dev>
In-Reply-To: <480915.rc2702007187@nixpkgs.nixlore.dev>
References: <480915@nixpkgs.nixlore.dev> <480915.rc2702007187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480915#discussion_r2702615714
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
> @@ -28,14 +28,14 @@
> [...]
>    godotBuildDescription = "X11 tools";
>  
>    src = fetchFromGitHub {
>      owner = "godotengine";
>      repo = "godot";
>      rev = "${self.version}-stable";
> -    sha256 = "sha256-4WQYO1BBDK9+eyblpI8qRgbBG4+qPRVZMjeAFAtot+0=";
> +    sha256 = "077k3np54qs4b5hl9bcbbpn3dnj80z9nzi3fyfcph7k6wc9n70wn";

I'm away from my laptop, so I won't be able to change this today.
