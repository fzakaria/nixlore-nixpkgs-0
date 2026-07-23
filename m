From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-guardian: 3.2.0 -> 3.3.3
Date: Thu, 23 Jul 2026 21:12:31 +0000
Message-ID: <544959.c5063480493@nixpkgs.nixlore.dev>
In-Reply-To: <544959@nixpkgs.nixlore.dev>
References: <544959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544959#issuecomment-5063480493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried all the missing deps from x86_64-linux and most of them were failing because of some wrong metadata in some packages. sfcgal also fails to build.
inventree build local and glitchtip I am fixing in another PR but metadata is also wrong in a dependency.
