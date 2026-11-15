From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Sun, 15 Nov 2026 12:15:58 +0000
Message-ID: <581542.c6894169931@nixpkgs.nixlore.dev>
In-Reply-To: <581542@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#issuecomment-6894169931
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is "[majority consensus](https://github.com/NixOS/nixpkgs/pull/583373#pullrequestreview-5804733997)" on the general direction here. Since it is not going to be productive to try to address every bit of feedback and suggestion for change, and since any change at this point would possibly invalidate previous approvals, the right thing to do is to merge this now.

Changes in specific implementation can then be opened as new PRs and discussed separately, if the authors of the still-open comments think these are important enough.

The two blocking comments are essentially proposing to go the previously-rejected way of adding specific instructions for LLMs. A decision on this has already been made, so these comments should not block this PR.

The suggestion to have the new SC make a decision on this misses the point about the SC's job (again!). The important task for the SC that relates to this PR is to stand up a new core team. Even if the core team still existed, its job would be to make a decision *when the community can't on its own*. However, that's just not the case here, even when some would like to phrase it that way. The feedback is overwhelmingly positive, so the community *has* decided.

On my push I just squashed the fixups.
