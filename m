From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 14:47:04 +0000
Message-ID: <430180.rc2249270239@nixpkgs.nixlore.dev>
In-Reply-To: <430180@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249270239
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parca-agent/package.nix b/pkgs/by-name/pa/parca-agent/package.nix
> @@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> -    description = "eBPF based, always-on profiling agent";
> +    description = "EBPF based, always-on profiling agent";

https://en.wikipedia.org/wiki/EBPF
