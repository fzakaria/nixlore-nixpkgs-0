From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] matrix-tuwunel: 1.6.1 -> 1.7.0
Date: Sun, 31 May 2026 09:01:17 +0000
Message-ID: <526252.r4396627137@nixpkgs.nixlore.dev>
In-Reply-To: <526252@nixpkgs.nixlore.dev>
References: <526252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526252#pullrequestreview-4396627137
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a minor version bump, so it should be fine to backport.

Also, upstream doesn't support the previous minor versions for security fixes, so if some serious problem is discovered (which happened twice last year), people will need to update to the latest version anyway.

Reviewed-by: scvalex <scvalex@users.noreply.github.com>
