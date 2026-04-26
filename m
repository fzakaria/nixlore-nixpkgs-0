From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbgpd: 6.8p0 -> 9.0 (+ refactorings)
Date: Sun, 26 Apr 2026 10:39:37 +0000
Message-ID: <509502.c4321837204@nixpkgs.nixlore.dev>
In-Reply-To: <509502@nixpkgs.nixlore.dev>
References: <509502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509502#issuecomment-4321837204
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're going to need to squash these commits into 2. One for the package update and one for the refactor. see [commit-conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) :)  

the names should be `openbgpd: 6.8p0 -> 9.0` and `openbgpd: refactor to ....`, or something like that
