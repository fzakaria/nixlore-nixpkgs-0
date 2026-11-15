From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.rtl8821cu: install module through modules_install
Date: Sun, 15 Nov 2026 04:51:24 +0000
Message-ID: <588465.c6889391691@nixpkgs.nixlore.dev>
In-Reply-To: <588465@nixpkgs.nixlore.dev>
References: <588465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588465#issuecomment-6889391691
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-linux` has been broken since Septenber: https://hydra.nixos.org/build/353090403

`aarch64-linux` has been broken since September: https://hydra.nixos.org/build/353090404

Updating to the latest commit to see if that clears up some of these failures.
