From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] python3Packages.fastmcp: apply upstream teardown fix for anyio >= 4.14
Date: Fri, 30 Oct 2026 01:38:09 +0000
Message-ID: <580411.r5707117513@nixpkgs.nixlore.dev>
In-Reply-To: <580411@nixpkgs.nixlore.dev>
References: <580411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580411#pullrequestreview-5707117513
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The code looks correct, but the commit message is not in line with what is acceptable.

1. It does not include Assisted-by tag, as per project guidelines.
2. The commit message is vastly longer than what could be considered reasonable. I suggest to trim it to title + a sentence or two giving a clue why it''s not a clean cherry-pick + necessary tags.

Otherwise it would be good to go. Please adjust the commit message and we can merge then.
