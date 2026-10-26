From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/podman: `virtualisation.podman.defaultNetwork.settings` written to a path podman no longer reads
Date: Mon, 26 Oct 2026 15:58:04 +0000
Message-ID: <574549.c6420642010@nixpkgs.nixlore.dev>
In-Reply-To: <574549@nixpkgs.nixlore.dev>
References: <574549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574549#issuecomment-6420642010
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YPares can you still reproduce this?
I just tried to reproduce this bug on 1f607aa79b6356ed45d3cd3c8079c196e79efa2c, but dns_enabled ends up true and aardvark-dns is running
