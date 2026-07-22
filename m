From: "jtrrll" <jtrrll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Wed, 22 Jul 2026 14:54:44 +0000
Message-ID: <542374.c5047732883@nixpkgs.nixlore.dev>
In-Reply-To: <542374@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#issuecomment-5047732883
X-GitHub-Login: jtrrll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `staging-nixos` the correct target branch? Shouldn't this target `staging`?

I think you're right? To me, the contributing docs are not very clear on the difference between `staging` and `staging-nixos`, and the @nixpkgs-ci bot suggested `staging-nixos` in a prior comment. Regardless, I'm happy to switch the target branch if needed. Thanks for reviewing!
