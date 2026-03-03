From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:29:14 +0000
Message-ID: <495715.c3990091310@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#issuecomment-3990091310
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I stopped reviewing just before the liberation-sans-narrow: cleanup commit - the comments repeat themselves.

Thanks for the quick review.

> Tip: when you try to push such a tree wide PR, try to reduce the scope of it as much as possible, to reduce friction.

I was worrying about that, so I pulled them out to separate commits.  Would it be better if I move the cleanup work to a separate PR?  As for the ordering, I understand there's no preferred style of how it should be, but I just thought it would be good to reorder them alphabetically while I'm at it.
