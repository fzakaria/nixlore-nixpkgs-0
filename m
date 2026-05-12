From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/starship: respect pre-set STARSHIP_CONFIG env variable
Date: Tue, 12 May 2026 08:22:35 +0000
Message-ID: <519081.r4270474517@nixpkgs.nixlore.dev>
In-Reply-To: <519081@nixpkgs.nixlore.dev>
References: <519081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519081#pullrequestreview-4270474517
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to Nixpkgs. Thank you for picking this up.

Fish changes look good to me; I'm not familiar with the `xonsh` syntax but it looks sensible. There's maybe a duplicate `$` character for `bash` and `zsh` but I'm not super familiar with variable management in `bash` so I could be wrong on that.
