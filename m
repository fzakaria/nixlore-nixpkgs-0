From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: fix darwin build with lld + revert
Date: Sat, 18 Jul 2026 19:18:47 +0000
Message-ID: <543296.c5012582462@nixpkgs.nixlore.dev>
In-Reply-To: <543296@nixpkgs.nixlore.dev>
References: <543296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543296#issuecomment-5012582462
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I rebase now the fix commit will get a new hash, so the master to staging-next merge would ignore the revert and re-apply the temporary fix. Not really sure how to deal with the review requests but sorry for the noise folks! This is my first time pr'ing to staging-next so apologies if I've done it the wrong way
