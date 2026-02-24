From: "pixelb" <pixelb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Tue, 24 Feb 2026 19:21:18 +0000
Message-ID: <487081.c3954238976@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3954238976
X-GitHub-Login: pixelb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





> I'm back to seeing intermittent failures (that, alas, I do not understand) in `./tests/cp/sparse-to-pipe.sh`

Do you have output from tests/test-suite.log?
You might get more info by adding `VERBOSE=yes` to the make check invocation
