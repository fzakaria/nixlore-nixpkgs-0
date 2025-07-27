From: "pascalj" <pascalj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsign: init at 0.7
Date: Sun, 27 Jul 2025 13:01:49 +0000
Message-ID: <428702.c3124397701@nixpkgs.nixlore.dev>
In-Reply-To: <428702@nixpkgs.nixlore.dev>
References: <428702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428702#issuecomment-3124397701
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay, thanks for your review, much appreciated!

I updated it accordingly (keeping it at 1 commit for the package init). I'm not 100% sure how to deal with the `BINDIR` in a more idiomatic way: it's now just `bin/` which seems to work fine.
