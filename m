From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: enforce Automation/AI policy for commit attribution
Date: Thu, 24 Sep 2026 03:41:09 +0000
Message-ID: <566358.c5807132938@nixpkgs.nixlore.dev>
In-Reply-To: <566358@nixpkgs.nixlore.dev>
References: <566358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566358#issuecomment-5807132938
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I prefer closing the PR to adding a blocking review because of this comment: https://discourse.nixos.org/t/should-we-add-ai-tool-co-authored-by-linting-to-ci/80177/2.

I see CI lints as helping guide contributors to get their PR to a mergeable standard, rather than filtering out PRs that aren't ready.

I understand the intention is to reduce reviewer strain by automatically closing low-effort generated PRs that are unlikely to meet the required standard. However, closing a PR can feel much more final and definitive, while a blocking review implicitly invites further iteration.
