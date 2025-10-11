From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] mountain-duck: 4.14.1.21330 -> 5.0.2.28022, add myself to maintainers
Date: Sat, 11 Oct 2025 09:39:49 +0000
Message-ID: <445059.c3393116192@nixpkgs.nixlore.dev>
In-Reply-To: <445059@nixpkgs.nixlore.dev>
References: <445059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445059#issuecomment-3393116192
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @iedame for info about what's acceptable to backport: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases
> 
> 
> 
> In this case, changes are significant - as @yzx9 pointed out - and most of them are bugfixes not related to security.

I see, makes sense. Thank you!
I was confused how backports works for Darwin-only packages because I follow a few maintainers that apparently backports all releases.
