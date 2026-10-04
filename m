From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nebula: 1.10.3 -> 1.11.1
Date: Sun, 04 Oct 2026 22:45:19 +0000
Message-ID: <556602.c5985274019@nixpkgs.nixlore.dev>
In-Reply-To: <556602@nixpkgs.nixlore.dev>
References: <556602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556602#issuecomment-5985274019
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current ~~plan~~ hope is finding the time before breaking changes freeze to look into this and that i then find something satisfactory. (I'm a bit hesitant to even mention that because i don't want to discourage anyone from getting it done themselves :see_no_evil: That would be quite appreciated!)

But i do think we should otherwise discuss at some point whether we would accept a reduced (or even no) test coverage for the time being as long as there was some manual testing.
Otherwise I'm a bit worried that during the 26.11 period we could run into a situation where we have a to either bump regardless or mark as vulnerable because there is a security reason for it.
But i just hope it won't come to us having to make that call and we find something satisfactory in time ... but then i also have spent less time then you on this.
