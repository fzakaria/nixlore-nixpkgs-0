From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Mon, 02 Feb 2026 13:15:04 +0000
Message-ID: <484191.c3835059868@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3835059868
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes it works. It works with french layout too. just lost this configuration at boot and later when sway is launched.
I have adapted the systemd service to have this restart after greetd.

https://github.com/NixOS/nixpkgs/issues/413128 this my real issue
