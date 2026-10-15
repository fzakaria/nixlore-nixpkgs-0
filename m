From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio-experimental, factorio-headless-experimental: 2.1.21 -> 2.1.22
Date: Thu, 15 Oct 2026 12:46:58 +0000
Message-ID: <574430.rc4283121005@nixpkgs.nixlore.dev>
In-Reply-To: <574430.patch.3f59731c72f9@nixpkgs.nixlore.dev>
References: <574430@nixpkgs.nixlore.dev> <574430.patch.3f59731c72f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574430#discussion_r4283121005
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
> @@ -152,4 +166,4 @@
>        }
>      }
>    }
> -}
> +}

hmm, did the update script remove the newline at the end? that's a bug :/
