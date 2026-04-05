From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Sun, 05 Apr 2026 14:44:21 +0000
Message-ID: <501635.c4188995995@nixpkgs.nixlore.dev>
In-Reply-To: <501635@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#issuecomment-4188995995
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also mention that the new wrapper script should furthermore prevent the error in the last PR @nbdd0121 as it loads the env properly. It's needed for proper behavior as expected by the upstream.

If you have any comments I'm happy to discuss this, I've been really busy with work recently and only just got the time today to get around to this. Apologies to the ppl that use this package rn.
