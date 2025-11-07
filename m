From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyemu: fix build
Date: Fri, 07 Nov 2025 15:23:11 +0000
Message-ID: <458195.c3503169842@nixpkgs.nixlore.dev>
In-Reply-To: <458195@nixpkgs.nixlore.dev>
References: <458195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458195#issuecomment-3503169842
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(side note: `i686` is *very* broken because 128 bit ints don't exist on that platform. Shouldn't be a big deal though, its not in CI. I just saw multi and figured i'd see what happens if i build that too)
