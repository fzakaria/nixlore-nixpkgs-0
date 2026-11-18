From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byterover-cli: init at 3.16.1
Date: Wed, 18 Nov 2026 04:52:32 +0000
Message-ID: <533625.c6969431963@nixpkgs.nixlore.dev>
In-Reply-To: <533625@nixpkgs.nixlore.dev>
References: <533625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533625#issuecomment-6969431963
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this — I'm not going to pursue getting this package into nixpkgs after all.

The branch has since been reworked to build from source (upstream is public now), so anyone who wants to pick it up can reuse the `brv-transport-client` subpackage handling and the current hashes:
https://github.com/knightfemale/nixpkgs/tree/byterover-cli
