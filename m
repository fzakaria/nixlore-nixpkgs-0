From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_19: remove
Date: Sat, 25 Apr 2026 13:40:40 +0000
Message-ID: <512639.rc3142008615@nixpkgs.nixlore.dev>
In-Reply-To: <512639.patch.ce8e406d5e00@nixpkgs.nixlore.dev>
References: <512639@nixpkgs.nixlore.dev> <512639.patch.ce8e406d5e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512639#discussion_r3142008615
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -698,6 +690,7 @@ in
>      linux_6_15 = throw "linux 6.15 was removed because it reached its end of life upstream"; # Added 2025-08-23
>      linux_6_16 = throw "linux 6.16 was removed because it reached its end of life upstream"; # Added 2025-10-22
>      linux_6_17 = throw "linux 6.17 was removed because it reached its end of life upstream"; # Added 2025-12-22
> +    linux_6_19 = throw "linux 6.19 was removed because it reached its end of life upstream"; # Added 2025-04-23

It's 2026 now ;-)
