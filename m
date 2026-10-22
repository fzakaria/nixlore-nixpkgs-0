From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: 8.9.0 -> 9.1.1
Date: Thu, 22 Oct 2026 16:08:45 +0000
Message-ID: <574030.r5617260663@nixpkgs.nixlore.dev>
In-Reply-To: <574030@nixpkgs.nixlore.dev>
References: <574030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574030#pullrequestreview-5617260663
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

To be honest, I'm not the biggest fan of this particular structure (I think it's preferable to have the src definition directly in the derivation and inherit it using finalAttrs), but this way works as well.

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
