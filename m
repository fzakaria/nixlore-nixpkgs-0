From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hickory-dns: 0.26.0 -> 0.26.1
Date: Fri, 01 May 2026 17:34:33 +0000
Message-ID: <515526.c4360683407@nixpkgs.nixlore.dev>
In-Reply-To: <515526@nixpkgs.nixlore.dev>
References: <515526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515526#issuecomment-4360683407
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to have you on board. I always appreciate when upstream gets involved. :) I hope @uninsane agrees, but if not we can revisit.

We could backport the 0.26 line if we think the security issues are concerning enough. Otherwise, 26.05 should be out soonish.

Moving forward (26.05+) I'd suggest a default policy of backport releases, unless there are significant breaking changes.
