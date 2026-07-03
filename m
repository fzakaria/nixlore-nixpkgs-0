From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-26.05] cmake: 4.1.2 -> 4.1.6
Date: Fri, 03 Jul 2026 10:09:21 +0000
Message-ID: <537976.c4875106581@nixpkgs.nixlore.dev>
In-Reply-To: <537976@nixpkgs.nixlore.dev>
References: <537976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537976#issuecomment-4875106581
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's probably fine or even better for this PR to targets `staging-26.05` directly if we want `4.1.6` in `26.05`. On another note it should not be backported to `release-26.05` but to `staging-26.05` if we go the other way.
