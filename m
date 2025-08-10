From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.workspaces-nvim: init at 2024-10-08
Date: Sun, 10 Aug 2025 10:55:38 +0000
Message-ID: <432480.c3172544389@nixpkgs.nixlore.dev>
In-Reply-To: <432480@nixpkgs.nixlore.dev>
References: <432480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432480#issuecomment-3172544389
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi there and welcome to Nixpkgs.
> 
> Have you read the `vimPlugins` README and `pkgs/applications/editors/vim/plugins/generated.nix`'s top comment? You should've added a line to the list of plugin repos and run a script to generate a recipe for it.
> 
> Also the correct title prefix should be `vimPlugins.workspaces-nvim`, do not drop the package scope you're adding to. Plus, CI will know what exactly to build.

Hi, sorry!! I wasn't aware that CI did that. I didn't see the readme for the vimplugins bit, I've hopefully done it correctly now :)
