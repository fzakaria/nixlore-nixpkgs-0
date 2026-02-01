From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dix: 1.4.0 -> 1.4.1
Date: Sun, 01 Feb 2026 11:41:53 +0000
Message-ID: <483473.c3830929395@nixpkgs.nixlore.dev>
In-Reply-To: <483473@nixpkgs.nixlore.dev>
References: <483473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483473#issuecomment-3830929395
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > fixed in 1.4.2, pr coming up in a bit. I'd recommend passing the `--force-correctness` flag if you're using it for ci, that way it'll _always_ work. I'll document this better in a bit, I wanted to get the fix out quickly.
> 
> Thanks!

really sorry about that, we'll be adding proper tests to catch regressions in the future.
