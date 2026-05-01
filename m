From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 21:03:12 +0000
Message-ID: <514587.rc3175213264@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3168974757@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3168974757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3175213264
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +The following sections give more detail.
> +
> +## Scope
> +
> +Any use of automated tools to generate non‐trivial amounts of output as part of a contribution, in whole or in part, verbatim or edited, is covered by this policy, except as listed in the Exemptions section.
> +Both LLM‐based AI tools and hand‐written automation are covered.
> +Contributions include code and documentation in commits, commit messages, pull request summaries and reviews, issue and vulnerability reports, GitHub comments, and Matrix messages.
> +The covered venues are the GitHub repositories for Nixpkgs and [related projects](https://github.com/orgs/NixOS/teams/nixpkgs-core/repositories) under the jurisdiction of the Nixpkgs core team, and Matrix rooms that are focused on development of those projects.

FWIW, this policy does already cover PR comments; I think https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3175207606 is relevant to your points here. Discourse topics are not covered at present, but topics about Nixpkgs development perhaps could be; see https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3175198295.

Given our jurisdiction, I would say that interpretation and enforcement of the CoC clause more generally, and setting policy that applies beyond Nixpkgs, is a matter for moderation and the Steering Committee. As I said in the other comment, we’d of course be very happy to see our work here grow into a more widely‐applicable policy in future.
