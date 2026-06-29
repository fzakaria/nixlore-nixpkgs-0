From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: init
Date: Mon, 29 Jun 2026 18:39:38 +0000
Message-ID: <536668.c4835808414@nixpkgs.nixlore.dev>
In-Reply-To: <536668@nixpkgs.nixlore.dev>
References: <536668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536668#issuecomment-4835808414
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If taking this approach instead of something minimal like #534657, at a minimum, I think we need to know who will maintain this. I fear that this file will become an append-only log of things people felt they needed to add before their [otherworldly patron](https://www.dndbeyond.com/classes/7-warlock#OtherworldlyPatrons) did what they wanted. When would anyone ever have the confidence to remove something from this file? In the absence of an objective way to determine that a line is no longer load-bearing for the current generation of LLMs, such calls would have to be made by someone or some team (or they never get made and this becomes an ever-growing pile of bloat). Who is stepping up to do that?

(This comment is not an endorsement, in general, of wizards multiclassing into warlocks. I'm approaching this as harm reduction — it may be globally optimal to offer clean needles to the public, even if people shooting up is net harmful to society, because without that option people may make worse decisions.)
