From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.7.1 -> 9.8.0
Date: Mon, 06 Apr 2026 15:27:56 +0000
Message-ID: <498606.c4193143809@nixpkgs.nixlore.dev>
In-Reply-To: <498606@nixpkgs.nixlore.dev>
References: <498606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498606#issuecomment-4193143809
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We'll need it before ZHF anyway, right?
> 
> Why?

Well, I thought it was better to break things before this period, when you're supposed to *fix* things. Also, during ZHF, people may be more proactive to fix other dependant projects. Also I think it'd be nice to have it in NixOS 26.05.

None of those are really deal-breakers though, because I guess we can still backport later.
