From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Thu, 30 Jul 2026 07:23:57 +0000
Message-ID: <501444.c5127887125@nixpkgs.nixlore.dev>
In-Reply-To: <501444@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#issuecomment-5127887125
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

force-pushed: message-only amend to add the `Assisted-by:` trailer required by the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy). the commits here predate that policy landing on master (#514587, merged 2026-05-18), so they only carried a `Co-Authored-By` line, which the policy explicitly says does not satisfy the requirement.

no code changed - the tree is byte-identical, only commit messages differ. doing this across my open PRs after the note on #511328.

---

disclosure per the same policy: this comment was drafted with Claude Code (claude-opus-5).
