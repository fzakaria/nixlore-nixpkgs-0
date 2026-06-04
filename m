From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 148.0.7778.215-1 -> 149.0.7827.53-1
Date: Thu, 04 Jun 2026 20:52:49 +0000
Message-ID: <528125.r4431394419@nixpkgs.nixlore.dev>
In-Reply-To: <528125@nixpkgs.nixlore.dev>
References: <528125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528125#pullrequestreview-4431394419
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/3jkzjd1y7v5qrlz6sxw9mf55lp17bd3r-vm-test-run-chromium-ungoogled
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
