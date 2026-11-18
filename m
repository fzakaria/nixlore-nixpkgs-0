From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solarus-quest-editor: fix build with Qt 6.12
Date: Wed, 18 Nov 2026 18:16:30 +0000
Message-ID: <589951.c6987442069@nixpkgs.nixlore.dev>
In-Reply-To: <589951@nixpkgs.nixlore.dev>
References: <589951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589951#issuecomment-6987442069
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we upstream this fix?

I changed the approach to match upstream style as closely as possible and opened https://gitlab.com/solarus-games/solarus/-/merge_requests/1758

The patch here now matches it, and I linked the MR in the patch comment.

Edit: merged upstream, changed PR to use it instead. Nothing changed, so latest nixpkgs-review-gha is still true.
