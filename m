From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 02 Jul 2026 22:16:33 +0000
Message-ID: <527821.rc3516380194@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435397617@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435397617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516380194
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iocaine/2.nix b/pkgs/by-name/io/iocaine/2.nix

the module never matched it, and this gives e.g. @sugar700 (https://github.com/NixOS/nixpkgs/pull/467331#issuecomment-3608448404) a chance to switch to `iocaine_2` so that her workflow doesn't break
