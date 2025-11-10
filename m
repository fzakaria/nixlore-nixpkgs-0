From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: fix virtualbox-image grub-install target
Date: Mon, 10 Nov 2025 23:22:12 +0000
Message-ID: <460092.c3514324326@nixpkgs.nixlore.dev>
In-Reply-To: <460092@nixpkgs.nixlore.dev>
References: <460092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460092#issuecomment-3514324326
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test allDrivers.virtualbox.headless allDrivers.virtualbox.host-usb-permissions allDrivers.virtualbox.net-hostonlyif allDrivers.virtualbox.simple-cli allDrivers.virtualbox.simple-gui allDrivers.virtualbox.systemd-detect-virt
