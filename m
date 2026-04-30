From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/haskell/eval-pkg-sets.sh: add script for checking eval
Date: Thu, 30 Apr 2026 11:02:39 +0000
Message-ID: <510902.c4351894324@nixpkgs.nixlore.dev>
In-Reply-To: <510902@nixpkgs.nixlore.dev>
References: <510902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510902#issuecomment-4351894324
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this may still be useful as it is much faster and will catch 99% of eval failure caused by `update-package-set.sh`.
