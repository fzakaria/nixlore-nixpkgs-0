From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: allow to patch the conf file for check phase and warn users
Date: Sun, 07 Jun 2026 09:18:36 +0000
Message-ID: <528138.c4642050273@nixpkgs.nixlore.dev>
In-Reply-To: <528138@nixpkgs.nixlore.dev>
References: <528138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528138#issuecomment-4642050273
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, any clue what's up with the test? It seems to fail eval because of an (unrelated) nix update. Maybe a rebase would help?

Couldn't find an issue or commit addressing this though (very cursory check), not sure what's up and if others are also running into this
