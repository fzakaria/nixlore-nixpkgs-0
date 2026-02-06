From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Fri, 06 Feb 2026 19:50:54 +0000
Message-ID: <476301.rc2775757660@nixpkgs.nixlore.dev>
In-Reply-To: <476301.patch.a61e4dbb180c@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev> <476301.patch.a61e4dbb180c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#discussion_r2775757660
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh

re `cygwin-dll-link: link DLLs in /lib/ by default`

commit message seems a bit different than the actual change? Seems to me this is more about finding things than deciding where they go?
