From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_16: use sys `aws-lc` and `rust-jemalloc-sys`
Date: Fri, 13 Nov 2026 21:25:26 +0000
Message-ID: <587371.c6865291145@nixpkgs.nixlore.dev>
In-Reply-To: <587371@nixpkgs.nixlore.dev>
References: <587371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587371#issuecomment-6865291145
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, seems to work. But will leave it open for someone else to test on live system. 

Might overlay this PR with the `nixosTest` in #552103 to confirm
