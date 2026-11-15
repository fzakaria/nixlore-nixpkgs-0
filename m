From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: clarify to check AI policy's compliance checkmarks
Date: Sun, 15 Nov 2026 13:14:09 +0000
Message-ID: <582093.c6894856654@nixpkgs.nixlore.dev>
In-Reply-To: <582093@nixpkgs.nixlore.dev>
References: <582093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582093#issuecomment-6894856654
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, making it mandatory works for me and would get to the point. The current user experience (so to say) of opening a PR and whether that checkmark should be checked is … off.

Picking up @RaitoBezarius https://github.com/NixOS/nixpkgs/pull/585559#issuecomment-6894604203, we could introduce CI checks about the PR body. There's no CI check for the other contributing/readmes checkmark so far.

I can do the PR for these CI checks, but would do so in another PR and close this one then.
