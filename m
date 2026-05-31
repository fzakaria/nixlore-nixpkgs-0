From: "nmatavka" <nmatavka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireshare: init at 7.0
Date: Sun, 31 May 2026 17:28:25 +0000
Message-ID: <526417.c4587492457@nixpkgs.nixlore.dev>
In-Reply-To: <526417@nixpkgs.nixlore.dev>
References: <526417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526417#issuecomment-4587492457
X-GitHub-Login: nmatavka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. NOW the script I use to do this works. (Human-authored script/rollout tool.) It was broken... but only for GitHub workflows (GitLab and the other workflows I had in it worked fine). Thanks go to @mgorny @sandarukasa and @aleksanaa for their valuable hints—I'll be sure to pay it forward.

(For any and everyone else, please have a bit of patience with me. I have never done package-maintainer work **on GitHub** before, though I expect you won't have any further trouble from me given that the big problem has been resolved.)
