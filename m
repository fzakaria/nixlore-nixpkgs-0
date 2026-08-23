From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Sun, 23 Aug 2026 16:13:50 +0000
Message-ID: <539430.c5386995230@nixpkgs.nixlore.dev>
In-Reply-To: <539430@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-5386995230
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pmarreck gave it a read and it looks okay to me, again not very familiar with mingw but thanks for catching the inverted polarity in EXCLUDE_BUILTINS!
