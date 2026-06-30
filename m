From: "mm1995tk" <mm1995tk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dalfox: build with rustPlatform
Date: Tue, 30 Jun 2026 14:17:51 +0000
Message-ID: <537065.c4844462644@nixpkgs.nixlore.dev>
In-Reply-To: <537065@nixpkgs.nixlore.dev>
References: <537065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537065#issuecomment-4844462644
X-GitHub-Login: mm1995tk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer. Done:

- Replaced the `Co-authored-by:` trailer with an `Assisted-by: Claude Code (Claude Opus 4.8)` trailer (force-pushed).
- Added the `Follows the automation/AI policy` checkbox and a disclosure note to the PR description.
- Restored the standard "Things done" template, leaving items I didn't do unchecked.

I prepared this with AI assistance but verified the build and ran `result/bin/dalfox` on x86_64-linux before submitting, and take responsibility for the change.
