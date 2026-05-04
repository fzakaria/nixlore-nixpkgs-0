From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uif2iso: fix build with gcc15, fix version
Date: Mon, 04 May 2026 19:53:02 +0000
Message-ID: <512570.c4374038081@nixpkgs.nixlore.dev>
In-Reply-To: <512570@nixpkgs.nixlore.dev>
References: <512570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512570#issuecomment-4374038081
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 512570` Commit: `2d351f7b2c4eae14c1b4408af008fd8300e43475`
> 
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> * uif2iso
> 
> ```
> trying https://gitweb.gentoo.org/repo/gentoo.git/plain/app-cdr/uif2iso/files/uif2iso-0.1.7c-fix_c23.patch?id=80ed6e7c6b7b628e80f9f76d614c49f583ed5152
>  > curl: (22) The requested URL returned error: 502
>  > error: cannot download uif2iso-0.1.7c-fix_c23.patch?id=80ed6e7c6b7b628e80f9f76d614c49f583ed5152 from any mirror
> ```
> 
> cant seem to download the patch... could be temporary error, will try again in an hour or so

Yes gentoo gitweb seems to be very unstable these days.
