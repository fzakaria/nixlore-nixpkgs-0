From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.textual: 5.3.0 -> 6.0.0
Date: Mon, 01 Sep 2025 12:46:51 +0000
Message-ID: <439136.r3173535937@nixpkgs.nixlore.dev>
In-Reply-To: <439136@nixpkgs.nixlore.dev>
References: <439136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439136#pullrequestreview-3173535937
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for updating!

I tested `isd`, works well.

I confirmed `renderable` is only in the tests for those 2 packages, so it won't cause runtime errors for users. Let's hope the other breaking changes work fine for packages with no tests

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
