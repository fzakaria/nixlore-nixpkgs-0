From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] glibc: 2.42-84 -> 2.44-25
Date: Tue, 22 Sep 2026 09:34:31 +0000
Message-ID: <557451.c5774243910@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451#issuecomment-5774243910
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The jobset](https://hydra.nixos.org/jobset/nixpkgs/pr-557451-glibc-2.44) doesn't look like a disaster even with both *-linux, at a glance.  So it should be OK to merge?  Being in the same cycle as gcc upgrade is perhaps not ideal, but stable 26.11 is not so much far off, so I'd say it's good to get such significant upgrades early (if at all).
