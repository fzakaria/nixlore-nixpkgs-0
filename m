From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsshd: 0.1.5 -> 0.1.6
Date: Sun, 18 Jan 2026 07:59:30 +0000
Message-ID: <481240.r3675309972@nixpkgs.nixlore.dev>
In-Reply-To: <481240@nixpkgs.nixlore.dev>
References: <481240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481240#pullrequestreview-3675309972
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream added new tests in this release that bind to a localhost UDP port and fail in the Darwin sandbox. I'll go ahead and approve this update and fix the Darwin tests afterward.

Reviewed-by: ljxfstorm <ljxfstorm@users.noreply.github.com>
