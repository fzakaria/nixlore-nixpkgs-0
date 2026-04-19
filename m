From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skills-ref: init at 0.1.0-unstable-2026-02-15
Date: Sun, 19 Apr 2026 22:30:08 +0000
Message-ID: <481655.c4276974112@nixpkgs.nixlore.dev>
In-Reply-To: <481655@nixpkgs.nixlore.dev>
References: <481655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481655#issuecomment-4276974112
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should wait until https://github.com/agentskills/agentskills/issues/114 is resolved.

In the meantime, you can add this as a derivation to your own projects. If upstream is saying "[the unofficial release] should raise a flag that someone took this package on PyPI", we shouldn't multiply that issue by also publishing it. We need to wait for them to be ready.

@steevj I'm sorry to be the bearer of bad news. This PR should be made a draft until we have a resolution upstream.
