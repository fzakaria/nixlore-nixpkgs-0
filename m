From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: move overrides to package.nix
Date: Wed, 04 Feb 2026 19:00:21 +0000
Message-ID: <485676.c3849211317@nixpkgs.nixlore.dev>
In-Reply-To: <485676@nixpkgs.nixlore.dev>
References: <485676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485676#issuecomment-3849211317
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed some changes in which the `let in` block is used to declare the specific version for packages.
I also moved `antlr` up there.
