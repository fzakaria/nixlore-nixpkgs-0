From: "lumi-me-not" <lumi-me-not@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 23:27:58 +0000
Message-ID: <514587.rc3164782098@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3164150206@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3164150206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3164782098
X-GitHub-Login: lumi-me-not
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

I'll add my own thoughts here, as a long-time NixOS user that is likely to jump ship if any GenAI contributions will be let in.

This policy is, to me, way too lax. I feel the bare minimum is something like what Rust is doing in https://github.com/rust-lang/rust-forge/pull/1040.

Personally, I am willing to compromise with using it to look things up, or to use it for reviews. But that is the furthest I would be ok with letting it in.

GenAI technology is fundamentally unethical, and I feel it is important to make a stance against it.
