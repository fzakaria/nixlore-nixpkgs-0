From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: livebook
Date: Fri, 25 Jul 2025 05:35:14 +0000
Message-ID: <427329.c3116461984@nixpkgs.nixlore.dev>
In-Reply-To: <427329@nixpkgs.nixlore.dev>
References: <427329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427329#issuecomment-3116461984
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rant: Man, livebook sure does depend on a lot of things. I wouldn't have guessed gcc, two versions of llvm, clang, ruby, python, perl, gtk, webkitgtk, qt6, and ghc are all necessary to build it, but they are. After this, I might see if I can get it to build on one of the `beamMinimal` package sets since that should at least cut out the graphical toolkits.

Holy moly, that's quite the list. Thanks for the effort!
