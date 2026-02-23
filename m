From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3.pkgs.beets: 2.5.1 -> 2.6.2
Date: Mon, 23 Feb 2026 06:20:47 +0000
Message-ID: <488255.c3942911429@nixpkgs.nixlore.dev>
In-Reply-To: <488255@nixpkgs.nixlore.dev>
References: <488255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488255#issuecomment-3942911429
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK Thanks, I'm merging. For the record, `beets-minimal.passthru.tests.with-new-builtin-plugin` fails to build, making ofborg's status "neutral", but I'm fine with it - only `beets.passthru.tests.with-new-builtin-plugin` is supposed to work.
