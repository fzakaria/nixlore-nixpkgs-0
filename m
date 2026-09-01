From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Tue, 01 Sep 2026 03:52:50 +0000
Message-ID: <558237.rc3900629116@nixpkgs.nixlore.dev>
In-Reply-To: <558237.rc3896699877@nixpkgs.nixlore.dev>
References: <558237@nixpkgs.nixlore.dev> <558237.rc3896699877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558237#discussion_r3900629116
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -68,6 +68,12 @@
>    "workspace-wallpapers@jonathan.aljl.eu" = "workspace-wallpapers";
>    "workspace-wallpapers@ero" = "workspace-wallpapers-2";
>  
> +  "power-menu@e6ad2020" = "power-menu";
> +  "power-menu@dodog.github.io" = "power-menu-2";
> +
> +  "system-monitor-panel@naimur" = "system-monitor-panel";
> +  "system-monitor-panel@gnome-shell-extensions" = "system-monitor-panel-2";

My bad, I have fixed that now.
