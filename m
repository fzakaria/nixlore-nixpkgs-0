From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 17:48:05 +0000
Message-ID: <589077.rc4589352872@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4589352872
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +   Harassment, personal attacks and repeated disregard for this process are [Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) matters.
> +
> +Most disagreements do not need step 2.
> +A social decision requires a reasonable amount of community consensus.
> +Use one of these forms of consensus:
> +
> +- Every party approves the decision.
> +- Nobody involved objects in the thread any more.

With "nobody" we mean committers? Or everyone?

I've been in situations where features were somewhat popular, but as a maintainer I can't accept something for being a major liability maintenance-wise (or stability wise).

Not sure I understand how this relates to "consulting maintainers".
