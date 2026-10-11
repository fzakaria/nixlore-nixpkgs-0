From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.libcxx: 21.1.6+apple-sdk-26.5 -> 22.1.6+apple-sdk-27.0
Date: Sun, 11 Oct 2026 03:24:17 +0000
Message-ID: <567433.rc4240100654@nixpkgs.nixlore.dev>
In-Reply-To: <567433.rc4239188760@nixpkgs.nixlore.dev>
References: <567433@nixpkgs.nixlore.dev> <567433.rc4239188760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567433#discussion_r4240100654
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix b/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix
> @@ -1,16 +1,16 @@
>  {
> -  # Use the text-based stubs and headers from the latest SDK (currently 15.x). This is safe because
> +  # Use the text-based stubs and headers from the latest SDK (currently 27.x). This is safe because

Removed.
