From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.50.5 -> 0.50.202510093-windowsjob
Date: Mon, 13 Oct 2025 12:59:08 +0000
Message-ID: <451101.c3397434925@nixpkgs.nixlore.dev>
In-Reply-To: <451101@nixpkgs.nixlore.dev>
References: <451101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451101#issuecomment-3397434925
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think we should ignore this one. It looks like something they were testing out from the [windows-child-process-job](https://github.com/anyproto/anytype-ts/commits/windows-child-process-job/) branch, but didn't mark as a pre-release.

The appimage, deb & rpm packages they host on their website still point to v0.50.5: https://download.anytype.io/
