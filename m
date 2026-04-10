From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.159.2 -> 0.160.1
Date: Fri, 10 Apr 2026 08:23:07 +0000
Message-ID: <508469.c4222201664@nixpkgs.nixlore.dev>
In-Reply-To: <508469@nixpkgs.nixlore.dev>
References: <508469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508469#issuecomment-4222201664
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merge bot runs on an interval (currently every 10 minutes) and scans PRs to perform merges. For CI checks, GitHub won't allow it to merge if CI/OfBorg fails, so it will normally enable auto-merge if CI checks are not yet completed, otherwise it gets added to the merge queue right away. I'm not sure why it came a little late today, this happened with another one of my PRs as well.
