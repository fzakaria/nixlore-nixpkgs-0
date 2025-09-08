From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Mon, 08 Sep 2025 06:12:59 +0000
Message-ID: <431612.rc2329233167@nixpkgs.nixlore.dev>
In-Reply-To: <431612.patch.0a9433bc44cb@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.patch.0a9433bc44cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2329233167
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/musl.patch b/pkgs/by-name/sc/scotch/musl.patch

Thanks for you fixup. I’m not familiar with the scotch/musl/static details. Will you submit a pr to upstream [scotch](https://gitlab.inria.fr/scotch) so that we can be confident in applying the patch?
