From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: move some things from the nixpkgs changelog to here
Date: Sun, 10 Aug 2025 11:55:18 +0000
Message-ID: <432348.rc2265249590@nixpkgs.nixlore.dev>
In-Reply-To: <432348.patch.8c1d1b0249b8@nixpkgs.nixlore.dev>
References: <432348@nixpkgs.nixlore.dev> <432348.patch.8c1d1b0249b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432348#discussion_r2265249590
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -81,21 +73,12 @@
>  
>  - The systemd initrd will now respect `x-systemd.wants` and `x-systemd.requires` for reliably unlocking multi-disk bcachefs volumes.
>  
> -- [`homebox` 0.20.0](https://github.com/sysadminsmedia/homebox/releases/tag/v0.20.0) changed how assets are stored and hashed. It is recommended to back up your database before this update.
> -

And here.
