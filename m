From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Wed, 24 Jun 2026 19:14:34 +0000
Message-ID: <534884.c4792796854@nixpkgs.nixlore.dev>
In-Reply-To: <534884@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#issuecomment-4792796854
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit concerned about the switch away from the universal package, given we swapped to it for good reason in #511768. I'd like to do some testing to make sure extensions are still working with this change, which is likely to take a few days for me to get to at least.

What are the packaging changes you're referring to, and why do they necessitate a switch back to the pre-compiled packages?
