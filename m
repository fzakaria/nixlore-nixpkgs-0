From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable more flaky tests
Date: Mon, 15 Sep 2025 23:27:28 +0000
Message-ID: <443250.c3294311963@nixpkgs.nixlore.dev>
In-Reply-To: <443250@nixpkgs.nixlore.dev>
References: <443250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443250#issuecomment-3294311963
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think of moving _all_ the tests into a `.tests.suite` passthru derivation?

And do we want to report these to upstream?
