From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 13:31:58 +0000
Message-ID: <485596.c3828526419@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#issuecomment-3828526419
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests no longer failing.

@ofborg test forgejo.sqlite3 forgejo.postgres forgejo.mysql forgejo-lts.sqlite3 forgejo-lts.postgres forgejo-lts.mysql
