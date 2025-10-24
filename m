From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curl-cffi: 0.12.0 -> 0.14.0b2
Date: Fri, 24 Oct 2025 22:49:13 +0000
Message-ID: <454616.rc2462173936@nixpkgs.nixlore.dev>
In-Reply-To: <454616.patch.a199e685955e@nixpkgs.nixlore.dev>
References: <454616@nixpkgs.nixlore.dev> <454616.patch.a199e685955e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454616#discussion_r2462173936
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
> @@ -60,6 +61,7 @@ buildPythonPackage rec {
>      httpx
>      proxy-py
>      pytest-asyncio
> +    pytest-timeout

Where is this from?
