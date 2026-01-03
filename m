From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Package.llm: build failure in tests
Date: Sat, 03 Jan 2026 19:36:28 +0000
Message-ID: <476258.c3707302733@nixpkgs.nixlore.dev>
In-Reply-To: <476258@nixpkgs.nixlore.dev>
References: <476258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476258#issuecomment-3707302733
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, thank you very much @Mrmaxmeier - I didn't really get to the root cause with bisection, as so many intermediate revisions are not in the nix cache and take forever to build.
