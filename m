From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paddlex: 3.6.1 -> 3.7.1
Date: Mon, 15 Jun 2026 01:02:23 +0000
Message-ID: <531814.r4493920404@nixpkgs.nixlore.dev>
In-Reply-To: <531814@nixpkgs.nixlore.dev>
References: <531814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531814#pullrequestreview-4493920404
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This PR is the breakage but just relaxing deps on paddleocr package seems to work fine.
No paddleocr has update 3.7.0 which is compatible to paddlex. Needs to update in one go. I will supersede this PR.

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
