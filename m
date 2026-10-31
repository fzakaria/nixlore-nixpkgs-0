From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 31 Oct 2026 05:05:04 +0000
Message-ID: <576414.c6539355314@nixpkgs.nixlore.dev>
In-Reply-To: <576414@nixpkgs.nixlore.dev>
References: <576414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576414#issuecomment-6539355314
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that sense I'd advocate for a vendored patch in nixpkgs which would properly fail to apply when the upstream changes hit, making it easy to remove (as opposed to carrying a silent noop forever).

@benaryorg Makes sense, I agree. I'll try to get a build going with such a patch, if you don't have one already.
