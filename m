From: "dvershinin" <dvershinin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gixy: 0.1.21 -> 0.2.54, switch upstream to maintained gixy-ng fork
Date: Fri, 03 Jul 2026 08:51:38 +0000
Message-ID: <527083.c4874479527@nixpkgs.nixlore.dev>
In-Reply-To: <527083@nixpkgs.nixlore.dev>
References: <527083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527083#issuecomment-4874479527
X-GitHub-Login: dvershinin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another gentle bump, @mweinelt. Still green (ofborg eval + linux/darwin builds) and mergeable. This switches `gixy` to the maintained `gixy-ng` fork and adds `python3Packages.ngxparse` in the same PR. Happy to rebase if it has drifted. Thanks!
