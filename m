From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yay: 12.5.2 -> 12.5.3
Date: Sat, 29 Nov 2025 01:18:08 +0000
Message-ID: <466114.r3520263485@nixpkgs.nixlore.dev>
In-Reply-To: <466114@nixpkgs.nixlore.dev>
References: <466114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466114#pullrequestreview-3520263485
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both executables run, though I don't get far without a `pacman-conf` executable in my `$PATH`. Presumably this is expected as I doubt this is new as of this patch release. I'll hold off on merging this myself unless it sits for a while in case someone who actually knows or uses `yay` wants to weigh in with a review.
