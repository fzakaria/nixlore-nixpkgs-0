From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: only set LANG if necessary
Date: Sat, 06 Sep 2025 21:45:15 +0000
Message-ID: <440746.r3193919773@nixpkgs.nixlore.dev>
In-Reply-To: <440746@nixpkgs.nixlore.dev>
References: <440746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440746#pullrequestreview-3193919773
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Funny, I had this change in my stack while trying to test cross builds directly from Darwin. (But IIRC it still failed for other reasons.)

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
