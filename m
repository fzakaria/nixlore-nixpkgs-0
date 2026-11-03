From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Tue, 03 Nov 2026 23:22:22 +0000
Message-ID: <581542.c6618034455@nixpkgs.nixlore.dev>
In-Reply-To: <581542@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#issuecomment-6618034455
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alternate situation is including AGENTS.md and other tooling that spells out to the *extremely steerable* agents what to do and how to write. And then to iterate on that and hone it in to whatever our consensus for what "good" might look like.

Right now "unscrupulous" is doing a Catch-22.

1. No LLM tooling in Nixpkgs
2. So only the default (whatever it is) applies
3. Which isn't anyone's favorite
4. So that LLM usage is banned

That "unscrupulous" judgement hasn't tried to use *any* of the levers available to solve the problem technically, just declared that it's a social problem by Bad People using Bad Things. I'm not here for it.

Concretely: We should adopt LLM tooling instead of this change.
