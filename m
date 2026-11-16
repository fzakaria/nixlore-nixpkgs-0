From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: we should instantly close PRs that don't contain the automation/ai and contribution checkboxs
Date: Mon, 16 Nov 2026 18:06:33 +0000
Message-ID: <551976.c6924798206@nixpkgs.nixlore.dev>
In-Reply-To: <551976@nixpkgs.nixlore.dev>
References: <551976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551976#issuecomment-6924798206
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, understood!

But that would put the burden of hinting at the AI policy (to read and understand, thus tick the checkbox) on the reviewer, which some might feel comfortable with, others not. Hopefully nobody argues with a CI check, with other people they do… don't know how I feel about that.

If we go this route, I could reopen https://github.com/NixOS/nixpkgs/pull/582093 because that is the solution without CI checks and simply clarifying that point in the AI policy. It kinda worked without the CI checks, just wasn't clear to everyone.

Adding CI checks adds compute, complexity, will probably lead to such AI agents behaviour and is a technical solution to a social problem (corny phrase I know, …).
