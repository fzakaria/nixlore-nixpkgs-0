From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angle: fix .pc and darwin dylib
Date: Tue, 09 Jun 2026 12:01:28 +0000
Message-ID: <528602.r4458306572@nixpkgs.nixlore.dev>
In-Reply-To: <528602@nixpkgs.nixlore.dev>
References: <528602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528602#pullrequestreview-4458306572
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Probably pretty typical yeah.

I had a nixpkgs-review-gha running. `x86_64-darwin` and `aarch64-darwin` built `angle`, `aarch64-linux` built `angle` and `ladybird`, `x86_64-linux` built `angle` but timed out on `ladybird`

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
