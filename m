From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icm: init at 0.10.49
Date: Sat, 16 May 2026 12:49:15 +0000
Message-ID: <519959.c4466897741@nixpkgs.nixlore.dev>
In-Reply-To: <519959@nixpkgs.nixlore.dev>
References: <519959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519959#issuecomment-4466897741
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tomasriveral There is absolutely no point in me trying to enable/fix a package on a platform which I have zero ability to test it on.

You can test it with 'nixpkgs-review-gha'. Or if it is just to make a broken package, just remove it from the platform. If someone wants it on those platforms, they might wanna do it properly.
