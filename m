From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprlandPlugins.mkHyprlandPlugin: support finalAttrs through lib.extendMkDerivation; update hyprland plugins
Date: Mon, 15 Sep 2025 17:31:18 +0000
Message-ID: <443076.rc2349669673@nixpkgs.nixlore.dev>
In-Reply-To: <443076.rc2349052835@nixpkgs.nixlore.dev>
References: <443076@nixpkgs.nixlore.dev> <443076.rc2349052835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443076#discussion_r2349669673
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix

Added a regex, tested and seemed to work fine.
