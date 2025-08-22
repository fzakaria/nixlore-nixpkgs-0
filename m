From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy3: why do we not include `python` and `python3` binaries?
Date: Fri, 22 Aug 2025 04:14:09 +0000
Message-ID: <435752.c3212972105@nixpkgs.nixlore.dev>
In-Reply-To: <435752@nixpkgs.nixlore.dev>
References: <435752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435752#issuecomment-3212972105
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may have jumped the gun a bit: it does seem to be standard among Linux distros to only include `pypy*` binaries. It's also the standard for `python3` not to include a `python` binary, though, so that doesn't necessarily mean we have to follow suit.
