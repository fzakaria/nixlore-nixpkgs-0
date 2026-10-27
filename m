From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ironbar: add systemd user service support
Date: Tue, 27 Oct 2026 03:17:00 +0000
Message-ID: <578887.rc4384754282@nixpkgs.nixlore.dev>
In-Reply-To: <578887.patch.aac46f29fb21@nixpkgs.nixlore.dev>
References: <578887@nixpkgs.nixlore.dev> <578887.patch.aac46f29fb21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578887#discussion_r4384754282
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/ironbar.nix b/nixos/modules/programs/wayland/ironbar.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  pkgs,
> +  config,
> +  ...
> +}:
> +

```suggestion
```
