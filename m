From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Wed, 18 Nov 2026 10:30:18 +0000
Message-ID: <589077.rc4612430233@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4612430233
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -354,6 +354,9 @@ Required status checks prevent PRs that fail them ("PR / ..." jobs) from being m
>  
>  For other pull requests, please see [I opened a PR, how do I get it merged?](#i-opened-a-pr-how-do-i-get-it-merged).
>  
> +You are responsible for the changes that you merge.
> +Refer to [Reverting changes][revert] to undo a change, and to [When committers disagree][merge-disagreement] when you and another committer disagree.

```suggestion
Refer to [Reverting changes][revert] to undo a change, and to [When people disagree][merge-disagreement] when you and another maintainer or committer disagree.
```
