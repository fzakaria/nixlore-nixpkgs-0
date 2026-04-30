From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 07:50:18 +0000
Message-ID: <514587.rc3166406241@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3164150206@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3164150206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3166406241
X-GitHub-Login: alyssais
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

The status quo is that LLM-generated contributions are already being let in to Nixpkgs, silently, with no attribution, because there are (with the exception of the code of conduct) zero rules governing their use.  As we said in the PR body, "We would like this policy to be seen as establishing consistent standards based on pre‐existing norms around automation and ruling out the most problematic cases, not as an endorsement by the project, nor necessarily as the final word on the matter."  It would be very difficult, and take a much longer time, for a near total ban on LLMs to gain widespread community acceptance, which would be necessary to have it enforced effectively.  (And there are also other unintended consequences to consider, like people maybe being more likely to use LLMs unattributed with such a policy.)

That's why we want to start with a more scoped policy that we hope will be broadly acceptable.  That doesn't preclude a stricter policy later, if consensus and legitimacy in the community can be achieved for it; it just means that we don't get stuck with no policy at all (de facto permitting unrestricted LLM use) unless and until we get to that point.
