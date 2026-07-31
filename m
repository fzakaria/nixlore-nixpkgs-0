From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Fri, 31 Jul 2026 16:43:24 +0000
Message-ID: <546761.rc3691959951@nixpkgs.nixlore.dev>
In-Reply-To: <546761.patch.3385a8a54a2a@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev> <546761.patch.3385a8a54a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761#discussion_r3691959951
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
> @@ -42,6 +42,10 @@ let
>            libtorrent-rasterbar.dev
>            libtorrent-rasterbar.python
>            setuptools

I don't think this is needed anymore, is it?
```suggestion
```
