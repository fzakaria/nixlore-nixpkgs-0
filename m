From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add clarifying explanation about reference documentation
Date: Fri, 19 Sep 2025 17:33:11 +0000
Message-ID: <442442.r3246062596@nixpkgs.nixlore.dev>
In-Reply-To: <442442@nixpkgs.nixlore.dev>
References: <442442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442442#pullrequestreview-3246062596
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The highlights you picked weren't sufficiently representative of the rules.
While initially I was tempted to extend them, I don't think we'll do a better job at describing it than Diataxis does, and we'd just end up slowly and painfully approaching the scope of that document over a long period of time anyway.

So let's skip that and give everyone the complete picture.

It's only an 8 minute read and it makes them a better developer. 0 minutes if they already apply it.

The remaining insights we need to convey are
- function documentation is reference documentation
- we have an extra rule on top of that

(see my suggestion)
