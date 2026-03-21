From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 34.0 -> 34.1
Date: Sat, 21 Mar 2026 00:04:37 +0000
Message-ID: <501718.rc2968463772@nixpkgs.nixlore.dev>
In-Reply-To: <501718.patch.7b59523f6e80@nixpkgs.nixlore.dev>
References: <501718@nixpkgs.nixlore.dev> <501718.patch.7b59523f6e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501718#discussion_r2968463772
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/7.nix b/pkgs/development/python-modules/protobuf/7.nix
> @@ -24,6 +24,7 @@ buildPythonPackage (finalAttrs: {
>    ];
>  
>    doCheck =
> +

And this newline?
