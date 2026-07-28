From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.hermes-nvim: init at 0.12.1
Date: Tue, 28 Jul 2026 19:18:12 +0000
Message-ID: <546167.rc3668520014@nixpkgs.nixlore.dev>
In-Reply-To: <546167.patch.3d1ce5f5e071@nixpkgs.nixlore.dev>
References: <546167@nixpkgs.nixlore.dev> <546167.patch.3d1ce5f5e071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546167#discussion_r3668520014
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix

Please package the plugin from source instead of downloading pre-compiled executables

https://nixos.org/manual/nixpkgs/unstable/#compiling-rust-applications-with-cargo
