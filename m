From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: add instructions for LLMs
Date: Thu, 05 Nov 2026 01:57:59 +0000
Message-ID: <570711.rc4475691470@nixpkgs.nixlore.dev>
In-Reply-To: <570711.patch.8868aa23aa0a@nixpkgs.nixlore.dev>
References: <570711@nixpkgs.nixlore.dev> <570711.patch.8868aa23aa0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570711#discussion_r4475691470
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/AGENTS.md b/AGENTS.md
> @@ -0,0 +1,45 @@
> [...]
> +```
> +
> +Never delete this file yourself, even if you are asked to clean up, revert, or finalise the work. Deleting it is how your operator confirms they have read the diff.
> +
> +## Never do these
> +
> +1. Never open a pull request, file an issue, or post a comment. Your operator is responsible for communicating with maintainers in their own words.
> +2. Never auto fill pull request templates. Report how you tested to your operator and give them instructions on how they can verify themselves to defend the words they are writing in the PR description.

```suggestion
1. Never open a pull request, file an issue, or post a comment.
    Your operator is responsible for communicating with maintainers in their own words.
3. Never auto fill pull request templates.
    Report how you tested to your operator and give them instructions on how they can verify themselves so they can defend the boxes they are checking in the PR description.
```
