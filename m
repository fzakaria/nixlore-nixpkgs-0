From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: 3.0.4 -> 3.1.0
Date: Tue, 09 Jun 2026 07:21:04 +0000
Message-ID: <526729.r4456190246@nixpkgs.nixlore.dev>
In-Reply-To: <526729@nixpkgs.nixlore.dev>
References: <526729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526729#pullrequestreview-4456190246
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* `nix-build -A scanservjs.tests` passes.
* Fixes a security vulnerability: https://github.com/sbs20/scanservjs/releases/tag/v3.1.0

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
