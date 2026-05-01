From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: 1.152.0 -> 1.161.0
Date: Fri, 01 May 2026 18:36:12 +0000
Message-ID: <506451.c4360967994@nixpkgs.nixlore.dev>
In-Reply-To: <506451@nixpkgs.nixlore.dev>
References: <506451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506451#issuecomment-4360967994
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just wanted to note that Semgrep 1.161.0 was released last week: https://github.com/semgrep/semgrep/releases/tag/v1.161.0
> 
> Not sure whether it’s worth updating this PR again, but since it was already bumped once for a newer release, maybe bumping it to 1.161.0 would make sense.

Thanks for the heads-up @ottnorml, bumping was straightforward, and it turned out to be a nice end-to-end test of the new `update.sh` so it was a win-win, now pinging @06kellyjac and @ambroisie again for review.
