From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2025.1.5526-1 -> 2026.0.5677-1
Date: Mon, 31 Aug 2026 14:05:49 +0000
Message-ID: <558407.c5479520013@nixpkgs.nixlore.dev>
In-Reply-To: <558407@nixpkgs.nixlore.dev>
References: <558407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558407#issuecomment-5479520013
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RohanHart @mausch @dylanmtaylor: Today, the version of `aws-workspaces` is `2025.1.5526-1`, but for some reason, it stopped working.

I investigated it a bit (I also created https://github.com/NixOS/nixpkgs/pull/558398 for the occasion), but I can't really find my way in the strace dump. I also asked an LLM to help, but it was not really helpful. I also tried to bump the package, but it's not helping. In order to not throw out the work I did for the bumping, I posted it here.

I therefore ask your help once more to try to figure out why this package is once again broken.

Thank you in advance.
