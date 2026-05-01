From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Fri, 01 May 2026 09:42:49 +0000
Message-ID: <496960.rc3172778276@nixpkgs.nixlore.dev>
In-Reply-To: <496960.patch.80f829b69a5c@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev> <496960.patch.80f829b69a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#discussion_r3172778276
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimlsp/package.nix b/pkgs/by-name/ni/nimlsp/package.nix

this package was seemingly broken with Nim 2.2.x, did it fixed itself for some reason? (I doubt it)
otherwise I think you should mark it as broken 🤔
