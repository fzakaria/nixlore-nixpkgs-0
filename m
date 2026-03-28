From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] penelope: fixed binary name
Date: Sat, 28 Mar 2026 23:31:31 +0000
Message-ID: <504533.r4026146146@nixpkgs.nixlore.dev>
In-Reply-To: <504533@nixpkgs.nixlore.dev>
References: <504533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504533#pullrequestreview-4026146146
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that we now have `$out/bin/penelope` on `x86_64-linux`
- Verified that the `penelope` binary does something, basic interaction works on `x86_64-linux`
- Verified that `penelope` builds on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
