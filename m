From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-review: 2.13.4 -> 2.13.5
Date: Tue, 28 Apr 2026 07:19:10 +0000
Message-ID: <514145.c4333144866@nixpkgs.nixlore.dev>
In-Reply-To: <514145@nixpkgs.nixlore.dev>
References: <514145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514145#issuecomment-4333144866
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about simply linking to without worrying about the version we ship https://github.com/jfmengels/node-elm-review/blob/main/CHANGELOG.md That gives most useful information - all the changes before and even after users could refer to.

If we link just to the release tag we loose all the intermediete versions that coud have happened in between.
