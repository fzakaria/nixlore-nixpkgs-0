From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: remove deprecated config attribute access
Date: Mon, 22 Jun 2026 02:41:30 +0000
Message-ID: <534082.rc3449531680@nixpkgs.nixlore.dev>
In-Reply-To: <534082@nixpkgs.nixlore.dev>
References: <534082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534082#discussion_r3449531680
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sftpgo.nix b/nixos/tests/sftpgo.nix
> @@ -160,7 +160,7 @@ in
>            httpPort
>          ];
>  
> -        # nodes.server.configure postgresql database
> +        # nodes.serverure postgresql database

minor issue
