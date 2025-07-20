From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Fix dangling symlinks build failure
Date: Sun, 20 Jul 2025 21:56:34 +0000
Message-ID: <426971.c3094816438@nixpkgs.nixlore.dev>
In-Reply-To: <426971@nixpkgs.nixlore.dev>
References: <426971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426971#issuecomment-3094816438
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this change a solution? Shouldn't there be no dangling symlinks in general? (Sorry if my question is stupid; I'm affected by the same problem, but I'm too unexperienced with NixOS to understand the consequences of this change.)
