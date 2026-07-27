From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openhomedevice: fix version
Date: Mon, 27 Jul 2026 11:35:03 +0000
Message-ID: <545894.c5090789606@nixpkgs.nixlore.dev>
In-Reply-To: <545894@nixpkgs.nixlore.dev>
References: <545894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545894#issuecomment-5090789606
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 In the source for the `tests.home-assistant-components.openhome`, it is set to `version = '2.2',` :eyes: 

It was set here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/default.nix#L136
