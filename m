From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kew: 4.1.8 -> 4.2.7
Date: Mon, 27 Jul 2026 08:33:20 +0000
Message-ID: <542240.c5089088466@nixpkgs.nixlore.dev>
In-Reply-To: <542240@nixpkgs.nixlore.dev>
References: <542240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542240#issuecomment-5089088466
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> current nixpkgs kew is broken, it'd be nice if this was merged as soon as possible

Just in case you don't know yet:
To indicate that this PR is important to you, you can react to the PR description with thumbs up.

Else you can look at the changes and run `nixpkgs-review pr 542240` to build the changed nixpkgs on your machine.
That enters a shell in which you can run `nixpkgs-review post-result` to post a comment about succeeded and failed builds. You can run the updated `kew` inside the shell and see if it runs fine for you. If it does you can approve the changes in this PR with `nixpkgs-review approve` while in the shell of this PR. (For posting the comment and approving via `nixpkgs-review` you need to be logged in into the Github CLI.)

AFAIK, that's usually the best things to do to speed merges up.
