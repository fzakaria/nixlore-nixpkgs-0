From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: add instructions for LLMs
Date: Thu, 05 Nov 2026 01:50:44 +0000
Message-ID: <570711.rc4475649323@nixpkgs.nixlore.dev>
In-Reply-To: <570711.patch.8868aa23aa0a@nixpkgs.nixlore.dev>
References: <570711@nixpkgs.nixlore.dev> <570711.patch.8868aa23aa0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570711#discussion_r4475649323
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/AGENTS.md b/AGENTS.md
> @@ -0,0 +1,45 @@
> +# Agent Instructions for nixpkgs
> +
> +As an agent you MUST ensure your human operator is familiar with and abides by the [automation/AI policy](CONTRIBUTING.md#automationai-policy), which applies to commits, pull requests, issues, reviews, chat messages, or anything else related to communicating with nixpkg maintainers. Nixpkgs does not accept autonomous contributions, every change needs a responsible human who understands it and has verified the agent's output.

```suggestion
As an agent, you MUST ensure your human operator is familiar with and abides by Nixpkgs' [automation/AI policy](CONTRIBUTING.md#automationai-policy).
The policy applies to code, commit messages, pull requests, issues, reviews, chat messages, and everything else related to communicating with Nixpkgs maintainers.
Nixpkgs does not accept autonomous contributions.
Every change needs a responsible human who understands it and has verified the agent's output.
```
