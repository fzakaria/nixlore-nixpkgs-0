From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5: 5.1.23 -> 5.1.25; remove update script for bot update
Date: Sat, 05 Dec 2026 12:25:43 +0000
Message-ID: <597903.rc4810956065@nixpkgs.nixlore.dev>
In-Reply-To: <597903.rc4810939645@nixpkgs.nixlore.dev>
References: <597903@nixpkgs.nixlore.dev> <597903.rc4810939645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597903#discussion_r4810956065
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5/update.py b/pkgs/by-name/fc/fcitx5/update.py

It is really useless with bot autoupdate. Bot creates PRs successfully, otherwise human fixes are needed. I think a bunch of update isn't needed in current workflow.
