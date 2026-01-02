From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.argh: fix build failure
Date: Fri, 02 Jan 2026 13:19:25 +0000
Message-ID: <476170.rc2657705739@nixpkgs.nixlore.dev>
In-Reply-To: <476170.patch.1605f294131b@nixpkgs.nixlore.dev>
References: <476170@nixpkgs.nixlore.dev> <476170.patch.1605f294131b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476170#discussion_r2657705739
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argh/default.nix b/pkgs/development/python-modules/argh/default.nix

Please vendor this patch to follow the guidelines:
- https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches

> *When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.*
