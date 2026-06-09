From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] scanservjs: 3.0.4 -> 3.1.0
Date: Tue, 09 Jun 2026 20:04:27 +0000
Message-ID: <530027.r4462022598@nixpkgs.nixlore.dev>
In-Reply-To: <530027@nixpkgs.nixlore.dev>
References: <530027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530027#pullrequestreview-4462022598
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* `nix-build -A scanservjs.tests` passed
* v3.1.0 fixes a security vulnerability (https://github.com/sbs20/scanservjs/releases/tag/v3.1.0)

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
