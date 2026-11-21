From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-edit: 0.4.0 -> 0.4.1
Date: Sat, 21 Nov 2026 23:45:13 +0000
Message-ID: <590943.r6008922810@nixpkgs.nixlore.dev>
In-Reply-To: <590943@nixpkgs.nixlore.dev>
References: <590943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590943#pullrequestreview-6008922810
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] source hash matches the v0.4.1 tag
- [x] diff is only version and hashes
- [x] follows current style guide

Nit, non-blocking: `rev = "v${finalAttrs.version}"` could be `tag`.

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
