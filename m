From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Sun, 21 Jun 2026 04:14:22 +0000
Message-ID: <533115.rc3447895117@nixpkgs.nixlore.dev>
In-Reply-To: <533115.rc3447305057@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev> <533115.rc3447305057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#discussion_r3447895117
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pythonOlder,
> +  setuptools,
> +  cffi,
> +  numpy,
> +  libjack2,
> +}:
> +
> +# https://pypi.org/project/JACK-Client/

Removed
