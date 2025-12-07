From: "wenbin-liu" <wenbin-liu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for seadrive-fuse, seadrive-gui
Date: Sun, 07 Dec 2025 12:53:17 +0000
Message-ID: <468353.rc2596288814@nixpkgs.nixlore.dev>
In-Reply-To: <468353.rc2596185652@nixpkgs.nixlore.dev>
References: <468353@nixpkgs.nixlore.dev> <468353.rc2596185652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468353#discussion_r2596288814
X-GitHub-Login: wenbin-liu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-fuse/package.nix b/pkgs/by-name/se/seadrive-fuse/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    libuuid
> +    sqlite
> +    libsearpc
> +    libevent
> +    curl
> +  ];
> +
> +  meta = {

Done
