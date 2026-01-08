From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] miniflux: clean up invalid checkFlags
Date: Thu, 08 Jan 2026 03:23:37 +0000
Message-ID: <477954.r3637520592@nixpkgs.nixlore.dev>
In-Reply-To: <477954@nixpkgs.nixlore.dev>
References: <477954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477954#pullrequestreview-3637520592
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A miniflux.tests
/nix/store/6c5l9cf3mr2g23l3gn55kyyl1wz5wl38-vm-test-run-miniflux
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
