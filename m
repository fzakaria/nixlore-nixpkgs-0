From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mercantile
Date: Sat, 25 Oct 2025 22:10:16 +0000
Message-ID: <455652.c3447810273@nixpkgs.nixlore.dev>
In-Reply-To: <455652@nixpkgs.nixlore.dev>
References: <455652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455652#issuecomment-3447810273
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try to build this package from `nixpkgs-unstable`?
Those failures have been fixed in #454113, but this PR [has not yet propagated to `nixos-unstable`](https://nixpkgs-tracker.ocfox.me/?pr=454113).
