From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrate-limiter: tests cleanup
Date: Fri, 07 Nov 2025 18:33:11 +0000
Message-ID: <454074.c3504162018@nixpkgs.nixlore.dev>
In-Reply-To: <454074@nixpkgs.nixlore.dev>
References: <454074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454074#issuecomment-3504162018
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like it needs a rebase since some other tests were recently disabled

Yep, looks like it's already fixed on `master`.  I rebased onto `master` and this PR is just a chore now.  I noticed that we don't need to disable the entire test path for some tests.
