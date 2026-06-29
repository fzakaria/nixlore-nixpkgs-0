From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-desktop: video no longer plays
Date: Mon, 29 Jun 2026 20:46:07 +0000
Message-ID: <519073.c4836864866@nixpkgs.nixlore.dev>
In-Reply-To: <519073@nixpkgs.nixlore.dev>
References: <519073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519073#issuecomment-4836864866
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks writing this issue and showing a workaround! I made a PR with it: [#536760](https://github.com/NixOS/nixpkgs/pull/536760). Please review!

This is a crude hack, not a solution. Some people have crashes with it, see thread above.

The QT version is unmaintained, the solution would be to migrate to the rust version.
