From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Fri, 11 Sep 2026 05:05:06 +0000
Message-ID: <553381.rc3986084154@nixpkgs.nixlore.dev>
In-Reply-To: <553381.rc3981418269@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.rc3981418269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3986084154
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +      qrcode
> +      openpyxl
> +      cryptography
> +      requests
> +      pyyaml
> +      opentelemetry-api
> +      opentelemetry-sdk
> +      uv

It's intentional; I added a comment.
