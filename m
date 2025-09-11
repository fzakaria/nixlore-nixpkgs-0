From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiratui: init at 1.1.0
Date: Thu, 11 Sep 2025 18:07:49 +0000
Message-ID: <442025.rc2341956078@nixpkgs.nixlore.dev>
In-Reply-To: <442025.r3213081014@nixpkgs.nixlore.dev>
References: <442025@nixpkgs.nixlore.dev> <442025.r3213081014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442025#discussion_r2341956078
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tonalite/default.nix b/pkgs/development/python-modules/tonalite/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-KksZMmEF9G3W4BJ8HuluVcSvm7po0AGqzSV94lHg0Ls=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  meta = {

Can you add yourself as a maintainer here, too?
