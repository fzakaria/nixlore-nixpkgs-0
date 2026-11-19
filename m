From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgactive: add broken package meta
Date: Thu, 19 Nov 2026 09:40:35 +0000
Message-ID: <590143.c7005396723@nixpkgs.nixlore.dev>
In-Reply-To: <590143@nixpkgs.nixlore.dev>
References: <590143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590143#issuecomment-7005396723
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I see you did not add the warning we usually add to these broken markers. In this case my comment does technically not 100% apply (it wouldn't break eval), but at the core it's the same: we expect this to be fixed very soon and PG19 support is *not expected* while not released, yet.

~~My apologies for missing the comment, would you still like to not move forward with this PR, it will probably be a month or so until the next release (speculative)~~

The released the next version hours ago. I will update the version in a new PR.
