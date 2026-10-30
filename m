From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2026.5.6 -> 2026.8.5
Date: Fri, 30 Oct 2026 08:40:13 +0000
Message-ID: <580618.rc4421843787@nixpkgs.nixlore.dev>
In-Reply-To: <580618.rc4420188019@nixpkgs.nixlore.dev>
References: <580618@nixpkgs.nixlore.dev> <580618.rc4420188019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580618#discussion_r4421843787
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
> @@ -1,11 +1,11 @@
>  {
> -  buildGoModule,
> +  buildGo127Module,

No: [proxy.patch](https://github.com/user-attachments/files/34172622/proxy.patch)
