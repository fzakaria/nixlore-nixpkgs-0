From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sddm: pam_zfs_key not rendered for SDDM after structured PAM conversion
Date: Sun, 03 May 2026 02:08:11 +0000
Message-ID: <515321.c4365182553@nixpkgs.nixlore.dev>
In-Reply-To: <515321@nixpkgs.nixlore.dev>
References: <515321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515321#issuecomment-4365182553
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you share more of your config 

Yes. I uploaded my config with the workaround.

workaround: https://github.com/mio-19/config-public/blob/860cc10c42d66e9e7fc0dd70f973f0e498410f3b/nixos/common.nix#L438

config: https://github.com/mio-19/config-public/tree/main/nixos  `.#nixosConfigurations.ipc`
