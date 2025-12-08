From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_6_18.nvidia_x11: Fails to build due to get_dev_pagemap API change
Date: Mon, 08 Dec 2025 12:54:21 +0000
Message-ID: <467814.c3626824318@nixpkgs.nixlore.dev>
In-Reply-To: <467814@nixpkgs.nixlore.dev>
References: <467814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467814#issuecomment-3626824318
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_~~@limwa it's merged in master but not backported to nixos-unstable yet: https://github.com/Kiskae/nixpkgs/blob/2d293cbfa5a793b4c50d17c05ef9e385b90edf6c/pkgs/os-specific/linux/nvidia-x11/default.nix#L112-L119~~_

whoops! my bad it is, it showed me @Kiskae/nixpkgs instead of @NixOS/nixpkgs : https://github.com/NixOS/nixpkgs/blob/f61125a668a320878494449750330ca58b78c557/pkgs/os-specific/linux/nvidia-x11/default.nix#L112-L119
