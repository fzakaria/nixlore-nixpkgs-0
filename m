From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] t3code: 0.1.8 -> 0.1.14
Date: Sun, 06 Dec 2026 05:09:33 +0000
Message-ID: <598204.c7452056006@nixpkgs.nixlore.dev>
In-Reply-To: <598204@nixpkgs.nixlore.dev>
References: <598204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598204#issuecomment-7452056006
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Carries these, each as its own commit with the author on Co-authored-by:

- #589125 by iamanaws, re-verified against v0.1.14 in the update commit
- #597431 by Yiyu Zhou, runtimePackages passthru
- #575673 by Merrkry, backend working directory
- #575675 by Merrkry, browser libraries and smoke tests, squashed

Nothing of theirs changed beyond the rebase onto 0.1.14.
