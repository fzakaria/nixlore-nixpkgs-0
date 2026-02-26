From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update dotlambda's email and name
Date: Thu, 26 Feb 2026 23:48:02 +0000
Message-ID: <489634.c3969902509@nixpkgs.nixlore.dev>
In-Reply-To: <489634@nixpkgs.nixlore.dev>
References: <489634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489634#issuecomment-3969902509
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think it makes sense to allow prompt injections
> 
> This isn't a prompt injection, it's a silly bug in anthropic's API. I suggest using a different API until they fix it.

They would (if they actually care about it) change the magic string, and we would do this whole dance again. Not a very good use of everyone's time.
