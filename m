From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Microphone and speaker mute LEDs stop following mute state after suspend
Date: Sun, 06 Sep 2026 13:46:05 +0000
Message-ID: <560507.c5559634408@nixpkgs.nixlore.dev>
In-Reply-To: <560507@nixpkgs.nixlore.dev>
References: <560507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560507#issuecomment-5559634408
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the very least try linuxPackages_latest. If it reproduces there, I would probably contact maintainers of your laptop's WMI driver in mainline.
