From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uploadserver: 6.0.5 -> 6.0.6
Date: Sun, 06 Dec 2026 05:06:08 +0000
Message-ID: <597771.c7452008926@nixpkgs.nixlore.dev>
In-Reply-To: <597771@nixpkgs.nixlore.dev>
References: <597771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597771#issuecomment-7452008926
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, with `__darwinAllowLocalNetworking = true;` the tests pass in the Darwin sandbox: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47610502043
