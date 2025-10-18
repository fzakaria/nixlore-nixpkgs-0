From: "parrot7483" <parrot7483@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: etc
Date: Sat, 18 Oct 2025 10:27:53 +0000
Message-ID: <452666.c3418186551@nixpkgs.nixlore.dev>
In-Reply-To: <452666@nixpkgs.nixlore.dev>
References: <452666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452666#issuecomment-3418186551
X-GitHub-Login: parrot7483
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code is pulled from [salsa.debian.org](https://github.com/NixOS/nixpkgs/blob/af05995b4d79beeb2c07db34bfa5a8e4968d4815/pkgs/by-name/pc/pcsclite/package.nix#L38) which also configures the systemd service 

> https://salsa.debian.org/rousseau/PCSC/-/blob/master/etc/pcscd.service.in
