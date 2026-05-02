From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-mdeditor: drop
Date: Sat, 02 May 2026 09:41:46 +0000
Message-ID: <515503.rc3176458430@nixpkgs.nixlore.dev>
In-Reply-To: <515503.rc3176296719@nixpkgs.nixlore.dev>
References: <515503@nixpkgs.nixlore.dev> <515503.rc3176296719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515503#discussion_r3176458430
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -197,7 +197,7 @@ More sophisticated prefixes are also possible:
>  | `vim: 1.0.0 -> 2.0.0`                                                    | `vim`                                                      |
>  | `vagrant: fix dependencies for version 2.0.2`                            | `vagrant`                                                  |
>  | `python3{9,10}Packages.requests: 1.0.0 -> 2.0.0`                         | `python39Packages.requests`, `python310Packages.requests`  |
> -| `python312.pkgs.numpy,python313.pkgs.scipy: fix build`                   | `python312.pkgs.numpy` , `python313.pkgs.scipy`            |
> +| `,python313.pkgs.scipy: fix build`                   | `python312.pkgs.numpy` , `python313.pkgs.scipy`            |

Yes, my b
