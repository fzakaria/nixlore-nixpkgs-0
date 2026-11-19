From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 11:12:57 +0000
Message-ID: <589604.c7007454483@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7007454483
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And yeah, there are in fact artisan commands to manage plugins with, `p:plugin:install` etc. but I think they need to be downloaded to the plugins directory first though as there is no command to download plugins, only to install/uninstall ones that have been downloaded/added in the panel.

That's fine, we can get the plugins from the Nix store
