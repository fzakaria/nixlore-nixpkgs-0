From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deconz: 2.31.2 -> 2.32.5
Date: Sun, 01 Mar 2026 15:49:20 +0000
Message-ID: <491223.r3872542351@nixpkgs.nixlore.dev>
In-Reply-To: <491223@nixpkgs.nixlore.dev>
References: <491223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491223#pullrequestreview-3872542351
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> A test defined in passthru.tests did not pass.

Works for me. (I mean, `NIXPKGS_ALLOW_UNFREE=1 nix-build -A deconz.tests` works on my system.)

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
