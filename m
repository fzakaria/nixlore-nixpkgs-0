From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: enable structuredAttrs
Date: Wed, 14 Oct 2026 11:09:04 +0000
Message-ID: <573863.c6166978303@nixpkgs.nixlore.dev>
In-Reply-To: <573863@nixpkgs.nixlore.dev>
References: <573863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573863#issuecomment-6166978303
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not, but because of this issue `nix store make-content-addressed` on mdbook itself is not enough to verify it doesn't change anything.
