From: "tiagolobocastro" <tiagolobocastro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p3x-onenote: 2025.10.111 -> 2026.4.132
Date: Mon, 09 Mar 2026 01:06:10 +0000
Message-ID: <497582.rc2902732382@nixpkgs.nixlore.dev>
In-Reply-To: <497582.patch.f6f9e6db7508@nixpkgs.nixlore.dev>
References: <497582@nixpkgs.nixlore.dev> <497582.patch.f6f9e6db7508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497582#discussion_r2902732382
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/p3/p3x-onenote/package.nix b/pkgs/by-name/p3/p3x-onenote/package.nix
> @@ -22,7 +22,7 @@ let
>      {
>        aarch64-linux = "sha256-sfnRzY+1flUdIM1ey9u00j9eiDa4u5bY/f3fupV+FKM=";
>        armv7l-linux = "sha256-ZnFSJE1VmvqSKZHBsMtvBbypsbY35z9X5T4bYT0DytU=";
> -      x86_64-linux = "sha256-lgZjVVBWPloqMWX0oryNB0lxgmJCBqC7pp0AjeUMjQM=";
> +      x86_64-linux = "sha256-j0BZAMVTi6WR0eLGbdxu1qgXjRVNCqk1dcCS7WC5ZlU=";

```suggestion
      aarch64-linux = "sha256-z2hhxPtvmnGZ0OvOsCcFg0rkbiv7QZvzeiR/jqigsSY=";
      armv7l-linux = "sha256-ooxv0uK7sys0HXRfeTQAGgsxjkaZHgASZJ0VojRr0ts=";
      x86_64-linux = "sha256-j0BZAMVTi6WR0eLGbdxu1qgXjRVNCqk1dcCS7WC5ZlU=";
```
