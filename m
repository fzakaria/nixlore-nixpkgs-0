From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxvdmtool: init at 0.2.0-unstable-2026-03-15
Date: Thu, 21 May 2026 17:34:30 +0000
Message-ID: <522719.r4339233607@nixpkgs.nixlore.dev>
In-Reply-To: <522719@nixpkgs.nixlore.dev>
References: <522719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522719#pullrequestreview-4339233607
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You would want to add `__structuredAttrs = true;` so that CI can stop complaining.
