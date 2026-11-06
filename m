From: "absintheg" <absintheg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add port closing option
Date: Fri, 06 Nov 2026 12:16:42 +0000
Message-ID: <583983.rc4492305162@nixpkgs.nixlore.dev>
In-Reply-To: <583983.rc4492212059@nixpkgs.nixlore.dev>
References: <583983@nixpkgs.nixlore.dev> <583983.rc4492212059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583983#discussion_r4492305162
X-GitHub-Login: absintheg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
> @@ -89,3 +113,4 @@ case $1 in
>      exit 1
>    ;;
>  esac
> +

Done, removed the line
