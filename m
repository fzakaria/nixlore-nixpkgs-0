From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yargen: rename from yarGen
Date: Sun, 15 Feb 2026 22:49:47 +0000
Message-ID: <489738.rc2810057165@nixpkgs.nixlore.dev>
In-Reply-To: <489738.patch.1d96888d17ca@nixpkgs.nixlore.dev>
References: <489738@nixpkgs.nixlore.dev> <489738.patch.1d96888d17ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489738#discussion_r2810057165
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yargen/package.nix b/pkgs/by-name/ya/yargen/package.nix
> @@ -1,11 +1,14 @@
> +# TODO: yargen has been deprecated in favor or [yargen-go](https://github.com/Neo23x0/yarGen-Go)
> +#       package yargen-go and drop yargen

not sure anyone would see this, since it is an unmaintained package
