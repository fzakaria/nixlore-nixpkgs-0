From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: guitarix
Date: Tue, 10 Mar 2026 16:14:19 +0000
Message-ID: <493717.c4032697166@nixpkgs.nixlore.dev>
In-Reply-To: <493717@nixpkgs.nixlore.dev>
References: <493717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493717#issuecomment-4032697166
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It _is_ Boost, and Arch folks already made a patch for it: https://gitlab.archlinux.org/archlinux/packaging/packages/guitarix/-/blob/258e779140bea9eb3ece880ebd1f66f3f0e60d39/boost-1.89.patch. But i'm currently reporting this to the upstream (brummer10/guitarix#261), so hopefully downstream patching won't be needed~~
i'm bloody blind, and it's already present in the upstream: https://github.com/brummer10/guitarix/commit/94b4910896e595d197b989d4017c4a31f39c5e3f
