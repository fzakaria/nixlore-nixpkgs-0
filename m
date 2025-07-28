From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Fix dangling symlinks build failure
Date: Mon, 28 Jul 2025 13:56:21 +0000
Message-ID: <426971.r3062897889@nixpkgs.nixlore.dev>
In-Reply-To: <426971@nixpkgs.nixlore.dev>
References: <426971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426971#pullrequestreview-3062897889
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for fixing the failure, I agree it would be better to fix the root cause of the broken symlink, but this is still much better than keeping the package in a failing state.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
