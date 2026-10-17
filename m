From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable websocket support
Date: Sat, 17 Oct 2026 08:16:18 +0000
Message-ID: <566474.c6231629673@nixpkgs.nixlore.dev>
In-Reply-To: <566474@nixpkgs.nixlore.dev>
References: <566474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566474#issuecomment-6231629673
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overrides removed.

We could consider enabling it by default for `curlMinimal` too, since it doesn't drag in any additional deps.
