From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chromium,chromedriver: 142.0.7444.162 -> 142.0.7444.175
Date: Tue, 18 Nov 2025 21:29:10 +0000
Message-ID: <462894.r3479783446@nixpkgs.nixlore.dev>
In-Reply-To: <462894@nixpkgs.nixlore.dev>
References: <462894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462894#pullrequestreview-3479783446
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A nixosTests.chromium
/nix/store/va4fgbg38p64ibzli24p8n543vmmqnb8-vm-test-run-chromium-stable
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
