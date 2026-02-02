From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.skytemple-rust: cleanup, fix for python>=3.14
Date: Mon, 02 Feb 2026 20:58:36 +0000
Message-ID: <485880.c3837420503@nixpkgs.nixlore.dev>
In-Reply-To: <485880@nixpkgs.nixlore.dev>
References: <485880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485880#issuecomment-3837420503
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still wonder what the benefit of this finalAttrs is compared to rec.

It makes overriding more usable. You can read more [here](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370).



> (hmm... Isn’t there supposed to be an "approve change" button? Probably due to the PR already being closed)

Indeed, the PR was already merged.
