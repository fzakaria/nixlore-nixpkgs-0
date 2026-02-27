From: "agucova" <agucova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update dotlambda's email and name
Date: Fri, 27 Feb 2026 00:41:12 +0000
Message-ID: <489634.c3970068325@nixpkgs.nixlore.dev>
In-Reply-To: <489634@nixpkgs.nixlore.dev>
References: <489634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489634#issuecomment-3970068325
X-GitHub-Login: agucova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This isn't a prompt injection, it's a silly bug in anthropic's API. I suggest using a different API until they fix it.

It's not a bug, it's an intentional magic string meant for testing refusals, see https://platform.claude.com/docs/en/test-and-evaluate/strengthen-guardrails/handle-streaming-refusals
