From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash: Documentation doesn't work
Date: Sat, 31 Jan 2026 17:38:15 +0000
Message-ID: <485355.c3828891146@nixpkgs.nixlore.dev>
In-Reply-To: <485355@nixpkgs.nixlore.dev>
References: <485355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485355#issuecomment-3828891146
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I figured this is a GnuCash issue, using hard dependancies from Gnome software.

> We could make this clearer in the error message to avoid confusing users

Consider the first thing a new user sees is the Welcome screen, which has an option to open the new user tutorial, so certainly a clearer error message would be great.

> It is kind of hard to express this dependency in just the gnucash derivation

Yelp is like 1 MB, does it require many dependancies itself?
