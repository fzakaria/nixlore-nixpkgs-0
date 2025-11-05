From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Wed, 05 Nov 2025 19:38:26 +0000
Message-ID: <458599.c3493000371@nixpkgs.nixlore.dev>
In-Reply-To: <458599@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#issuecomment-3493000371
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reasoning in the PR body says that this is bootstrapped without GHC, just from a C compiler. That would be the reason, I guess?

I thought it was a good one - if you think otherwise and think we should not do that, we can revert instead.
