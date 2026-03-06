From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/envfs: enabling envfs causes systemd boot failure if impermanence is also enabled
Date: Fri, 06 Mar 2026 04:40:51 +0000
Message-ID: <462556.c4009526475@nixpkgs.nixlore.dev>
In-Reply-To: <462556@nixpkgs.nixlore.dev>
References: <462556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462556#issuecomment-4009526475
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SaltedFishesNG are you using systemd-initrd? I think this only occurs if systemd initrd is *also* enabled.
