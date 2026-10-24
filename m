From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nova-filters: fix src and remove homepage
Date: Sat, 24 Oct 2026 21:24:42 +0000
Message-ID: <566582.c6389720199@nixpkgs.nixlore.dev>
In-Reply-To: <566582@nixpkgs.nixlore.dev>
References: <566582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566582#issuecomment-6389720199
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This stuff is almost 20 years old. I don't think it's smart to keep this if we already know there's no chance of it ever being maintained again. In my opinion this would suit better somewhere outside of nixpkgs. It's just to big of a risk.

By risk, I presume you mean security risk, right?
I'm no security expert, but this is very short simple code, with very limited interaction with the outside world.
Or, to put it in another way: I've never heard of an audio plugin becoming a security risk.
Am I mistaken?
If so, why?

On the other hand, I used this plugin in a mix just a few days ago, and I don't have a good alternative for it.
