From: "MaxCan-Code" <MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] growler-k: init at 0-unstable-2026-11-27
Date: Fri, 27 Nov 2026 17:44:09 +0000
Message-ID: <594272.c7224730184@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272#issuecomment-7224730184
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
$ git diff -M30% --compact-summary 1be1018 f61de9f
 .../by-name/{ng/ngn-k => gr/growler-k}/package.nix | 74 +++++++++++++++++-----
 pkgs/by-name/ng/ngn-k/repl-argv-1.patch (gone)     | 13 ----
 .../ng/ngn-k/repl-license-path.patch (gone)        | 13 ----
 pkgs/top-level/aliases.nix                         |  1 +
 4 files changed, 58 insertions(+), 43 deletions(-)
```
