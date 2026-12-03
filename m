From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: 2.8.1 -> 2.8.2
Date: Thu, 03 Dec 2026 00:18:07 +0000
Message-ID: <595833.r6161447274@nixpkgs.nixlore.dev>
In-Reply-To: <595833@nixpkgs.nixlore.dev>
References: <595833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595833#pullrequestreview-6161447274
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The tests didn't pass, but looking at the Matrix room for r-ryantm, it seems to be a bug on the base revision of Nixpkgs used in this PR. I will approve for now, and run the passthru tests locally.

This resolves CVEs, so getting this merged is quite important.

Reviewed-by: shymega <shymega@users.noreply.github.com>
