From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/yggdrasil: systemd unit makes empty /private-key file
Date: Sat, 20 Jun 2026 21:00:30 +0000
Message-ID: <531972.c4759974190@nixpkgs.nixlore.dev>
In-Reply-To: <531972@nixpkgs.nixlore.dev>
References: <531972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531972#issuecomment-4759974190
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either way I think `BindReadOnlyPaths` is not needed here as we could just point to the path in `/run/credentials/...` directly. If this change is desired I'm happy to open a PR.

If you want to, it'd be appreciated.
