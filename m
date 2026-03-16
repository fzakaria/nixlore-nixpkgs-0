From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.5.939 -> 1.6.0-alpha2
Date: Mon, 16 Mar 2026 17:13:49 +0000
Message-ID: <495932.r3955415397@nixpkgs.nixlore.dev>
In-Reply-To: <495932@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932#pullrequestreview-3955415397
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The changes per se look fine, but it seems that disabling compilation of the overlay for darwin is still required and currently missing.
