From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{9102,9122}: drop
Date: Tue, 02 Sep 2025 12:37:09 +0000
Message-ID: <439323.c3245145505@nixpkgs.nixlore.dev>
In-Reply-To: <439323@nixpkgs.nixlore.dev>
References: <439323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439323#issuecomment-3245145505
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think it necessarily has to be in the policy. I see the policy as giving us permission to remove them.

I like this PR very much, no matter what we do with 9.1{0,2}. On that issue I would tend to say: Let’s drop them unless we know of a specific regression from 1X.1 to 1X.2.
