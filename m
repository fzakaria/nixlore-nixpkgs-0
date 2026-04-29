From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 16:20:28 +0000
Message-ID: <514587.rc3162539851@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3162395613@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3162395613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3162539851
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
>  
>  Please don't blow up situations where progress is happening but is merely not going fast enough for your tastes.
>  Honking in a traffic jam will not make you go any faster.
> +
> +# Automation/AI policy

They will read CONTRIBUTING.md at times, and I have a global instruction on my system for my agent to do so, but AGENTS.md is directly injected into the context window as part of the system prompt (or at least automatically injected into the context window at the start of all conversations) so they don't even *have* to read it.
