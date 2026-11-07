From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: drop
Date: Sat, 07 Nov 2026 12:05:10 +0000
Message-ID: <582838.c6706710745@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838#issuecomment-6706710745
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the rules are clear, we're not arguing about those. if someone steps up to remove Nyxt, they'd be well in their right, even though i can personally disagree (as i already have).

The cited policy does not prescribe immediate deletion, prohibit temporary insecure marking, or specify a remediation deadline. It also says:

“This section describes a general framework of understanding and exceptions might apply.”

So:
- Only maintenance requirement is clear.
- That alone doesn’t establish that immediate deletion was the only appropriate response.
- Conversely, the policy doesn’t guarantee maintainers a grace period either.

> brave being used by more users? maybe also the target demographic of brave, which is very different from librewolf lets be honest here.

What specifically do you mean by “target demographic,” and how is it relevant to enforcing the security-maintenance requirement? Assumptions about who uses a browser aren’t a substitute for technical criteria.

> in conclusion, go open a PR to readd brave and also go find a committer willing to maintain it, good luck. this whole discussion is pointless.

“You can reverse it” isn’t a justification for the original decision, and “fix it yourself” isn’t an answer to a question about project policy. Discussing how that policy is enforced matters beyond this one package.
