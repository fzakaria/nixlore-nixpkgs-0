From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging 25.05]: xapian, xapian-omega, pythonPackages.xapian: 1.4.27 -> 1.4.28
Date: Wed, 16 Jul 2025 13:08:58 +0000
Message-ID: <425776.c3078537897@nixpkgs.nixlore.dev>
In-Reply-To: <425776@nixpkgs.nixlore.dev>
References: <425776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425776#issuecomment-3078537897
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this is now staging-25.05. Why are you going for 25.05 suddenly?

Because I messed this part up :disappointed: 

> should just be retargeted for staging

That's the intention of this PR. Just switching the target does not work because the patch is based on master.
