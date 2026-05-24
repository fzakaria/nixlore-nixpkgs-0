From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: add hello test
Date: Sun, 24 May 2026 12:06:53 +0000
Message-ID: <523017.r4352449896@nixpkgs.nixlore.dev>
In-Reply-To: <523017@nixpkgs.nixlore.dev>
References: <523017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523017#pullrequestreview-4352449896
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps you can refactor this to use [`testers.testEqualContents`](https://nixos.org/manual/nixpkgs/unstable/#tester-testEqualContents)
