From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redocly: 2.17.0 -> 2.46.0
Date: Sun, 11 Oct 2026 15:15:52 +0000
Message-ID: <550221.r5483809773@nixpkgs.nixlore.dev>
In-Reply-To: <550221@nixpkgs.nixlore.dev>
References: <550221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550221#pullrequestreview-5483809773
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on darwin, LGTM.

@jspdown We did actually name this package `redocly-cli` initially. Only renamed to align with repology at the time as that was the most up to date source. I didn't realize we could also do this with a custom version regex. That sounds like a good idea. Feel free to open a PR.

Also I don't really use this anymore so if anyone wants to help maintain, you can also add yourself to `maintainers`.

Reviewed-by: szlend <szlend@users.noreply.github.com>
