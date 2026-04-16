From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tor-browser: 15.0.8 -> 15.0.9
Date: Thu, 16 Apr 2026 08:01:43 +0000
Message-ID: <508168.c4258353920@nixpkgs.nixlore.dev>
In-Reply-To: <508168@nixpkgs.nixlore.dev>
References: <508168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508168#issuecomment-4258353920
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only packages, but also thousands of NixOS tests.  And we do run into regressions which block this commonly.  As posted, if you don't want to wait (less binaries, less QA), you can follow `release-25.11` or `nixos-25.11-small` instead.
