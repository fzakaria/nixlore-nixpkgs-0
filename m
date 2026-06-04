From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 17.1 -> 17.2
Date: Thu, 04 Jun 2026 12:49:12 +0000
Message-ID: <519170.c4622288231@nixpkgs.nixlore.dev>
In-Reply-To: <519170@nixpkgs.nixlore.dev>
References: <519170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519170#issuecomment-4622288231
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this release looks like a bugfix-release and would fix using `separateDebugInfo=true;` for Lix (and I believe Nix as well - cc @xokdvium I vaguely recall you mentioning me in some room for said bugfix last fall), I propose to backport this to 26.05's staging.

cc @yayayayaka @globin for opinions.
