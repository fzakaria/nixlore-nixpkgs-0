From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update dotlambda's email and name
Date: Sat, 28 Feb 2026 00:42:57 +0000
Message-ID: <489634.c3975891953@nixpkgs.nixlore.dev>
In-Reply-To: <489634@nixpkgs.nixlore.dev>
References: <489634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489634#issuecomment-3975891953
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having sat and thought about this, I feel bad for being so tongue-in-cheek about this and not being straightforward.

This is intentionally hostile towards anthropic-based[1] LLMs.

Obviously dotlambda does not want to be referred to by the magic refusal string in casual conversation. I assume the reason for this PR is to make it harder for LLM agents to search/use nixpkgs (although maybe dotlambda wants to encourage anthropic to change)

I personally do think it's silly that anthropic makes it so easy to break things in this way. But that's only a small part of the reason I approved this PR; mostly it was because I just don't like how most people use LLM agents. I have seen many projects forced to close contributions because of too many vibe-coded submissions[2]. I assume the other reviewers feel similarly

I regret approving this; This is not the proper way to express our frustration. Making nixpkgs harder for LLMs to interact with is a decision that should not be taken lightly.

----

<small>
[1] I assume it would be similarly hostile to other LLMs if there was an easy way.
[2] I *haven't* seen this issue in nixpkgs; I'm not sure if it's because someone is cleaning things up before I see it, or if there's just not very much slop getting submitted to nixpkgs.
</small>
