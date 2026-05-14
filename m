From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] zfs_2_4: 2.4.1 -> 2.4.2; zfs_2_3: 2.3.6 -> 2.3.7; nixosTests.zfs: fix and test with systemd stage 1
Date: Thu, 14 May 2026 13:45:27 +0000
Message-ID: <520044.c4451226115@nixpkgs.nixlore.dev>
In-Reply-To: <520044@nixpkgs.nixlore.dev>
References: <520044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520044#issuecomment-4451226115
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also not sure, if it was still worth it to BP it.
But I thought, if the release of 26.05 happens on the 2026-05-25 not everybody will switch day 1 to it.
Doing this BP allows the use of kernel 7.0 earlier and makes the switch a bit smaller with 26.05.

I'm currently running the nixpkgs-review-gha, and it's taking a bit of time. Will post it after it finishes.
