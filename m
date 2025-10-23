From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudlet: 4.17.2 -> 4.19.1
Date: Thu, 23 Oct 2025 18:23:27 +0000
Message-ID: <451846.rc2456623746@nixpkgs.nixlore.dev>
In-Reply-To: <451846.rc2456614511@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev> <451846.rc2456614511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846#discussion_r2456623746
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -23,6 +22,7 @@
>    discord-rpc,
>    yajl,
>    withDiscordRpc ? false,
> +  fetchpatch,

lol you're right
