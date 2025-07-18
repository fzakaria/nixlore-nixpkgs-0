From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Fri, 18 Jul 2025 19:47:27 +0000
Message-ID: <425977.c3090551035@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3090551035
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Presumably it just wants something that Tor passes via environment / arguments? Does it not work when launched by Tor via config?

Ye they clearly do want to be run from torrc configuration only as I understand it. Tor is possible to run from .sh (AntiTor.sh for me) but all transports produce this error. But its not a Nix issue so this may be closed as solved soon.
