From: "arthurrump" <arthurrump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Tue, 09 Dec 2025 19:39:55 +0000
Message-ID: <469340.c3633966435@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3633966435
X-GitHub-Login: arthurrump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is reproducible after a reboot; I did not try the upgrade without restarting. I'm not comfortable sharing my full configuration publicly, but I'll have a go at finding a more minimal config that gives the same issue. The fact that things are working fine for you suggests there is something in my configuration that causes the issue, so that gives me some motivation to find where that is.
