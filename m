From: "turbotimon" <turbotimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpi-imager: error: builder for '/nix/store/...-rpi-imager-1.9.4.drv' failed with exit code 1
Date: Mon, 17 Nov 2025 09:00:53 +0000
Message-ID: <461249.c3540661380@nixpkgs.nixlore.dev>
In-Reply-To: <461249@nixpkgs.nixlore.dev>
References: <461249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461249#issuecomment-3540661380
X-GitHub-Login: turbotimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after a `sudo nix-channel --update` (just now, 25.05) i still have this problem.. however the version from CaffeinatedOpe `nix-shell -p rpi-imager -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz` works
