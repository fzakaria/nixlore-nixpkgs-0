From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 7.0.0 -> 7.1.1
Date: Sun, 08 Nov 2026 00:12:09 +0000
Message-ID: <583310.r5815696041@nixpkgs.nixlore.dev>
In-Reply-To: <583310@nixpkgs.nixlore.dev>
References: <583310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583310#pullrequestreview-5815696041
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for leaving a nit comment once again, but the idea (even though I didn't specify that, my bad) was to have the disabledTests definition in the derivation directly, without the let/inherit indirection.
Other than that the PR looks good to merge.
