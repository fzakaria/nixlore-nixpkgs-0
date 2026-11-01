From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Sun, 01 Nov 2026 23:39:57 +0000
Message-ID: <581542.rc4437843921@nixpkgs.nixlore.dev>
In-Reply-To: <581542.rc4433543368@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev> <581542.rc4433543368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4437843921
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -924,6 +924,13 @@ Contributors are expected to be able to answer questions about their contributio
>  It is not permitted to submit automated contributions without any manual review or intervention, outside of standard community automation.
>  Automation without any manual review must not be used as the sole arbiter of whether to merge a change.
>  
> +## Use of LLM output in prose
> +
> +In general, and subject to the exemptions below, prose in pull request descriptions, comments, and reviews, as well as in commit message bodies (after the first line), must not contain LLM output.

Done (using somewhat different wording) in 73375fce67a5095d51de5f55e89ebf6c57a6e627.
