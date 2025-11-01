From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: fix permission in test workflow
Date: Sat, 01 Nov 2025 17:57:42 +0000
Message-ID: <457575.c3476627240@nixpkgs.nixlore.dev>
In-Reply-To: <457575@nixpkgs.nixlore.dev>
References: <457575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457575#issuecomment-3476627240
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pushed a first attempt, let's see what the Test workflow says. I might need to do the same further down for the maintainers team - although that is a slightly different endpoint.

I think the other case can only come up, if somebody tries to merge a PR that touches these CI files with the merge-bot. I'm OK with failing in that case :)
