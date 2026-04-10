From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Fri, 10 Apr 2026 09:06:48 +0000
Message-ID: <507836.c4222422568@nixpkgs.nixlore.dev>
In-Reply-To: <507836@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#issuecomment-4222422568
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This would be a good time to ship if you can get this in master before 2026-04-13 07:00 UTC we could have it in 26.05, #503391. Also non blocking change, I prefer to have a release note for this because that way users are aware of this change.
> 
> So just to make sure I understand, is the idea to have a release note saying we now have the x86_64-linux stdenv rooted in `minimal-bootstrap`, or should the release note bring up specifically the minimal-bootstrap refactoring from this PR? Or are you proposing we should try and finish #494106 in time so all linux stdenvs are rooted in minimal-bootstrap starting in 26.05? Sorry if this is a silly question!

It doesn't matter, either or.
