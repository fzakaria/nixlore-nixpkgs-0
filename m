From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Mon, 28 Sep 2026 12:58:37 +0000
Message-ID: <567803.rc4122405006@nixpkgs.nixlore.dev>
In-Reply-To: <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4122405006
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md

nit: as per [CI's feedback](https://github.com/NixOS/nixpkgs/actions/runs/36403574342/job/108866996215?pr=567803), please follow [Nixpkgs commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) rather than conventional commits.

Most of your commits should probably be scoped as things like: `doc`, `doc/readme`, `doc/styleguide`, `doc/{readme,styleguide}`, etc
