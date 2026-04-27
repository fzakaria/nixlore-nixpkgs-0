From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: fix incorrect changelogs
Date: Mon, 27 Apr 2026 19:24:13 +0000
Message-ID: <514132.c4329816950@nixpkgs.nixlore.dev>
In-Reply-To: <514132@nixpkgs.nixlore.dev>
References: <514132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514132#issuecomment-4329816950
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fsverity-utils` @ https://git.kernel.org/pub/scm/fs/fsverity/fsverity-utils.git/tree/NEWS.md is also a false positive.
At least for this package it may be caused by the https://github.com/TecharoHQ/anubis proxy they front it with.
