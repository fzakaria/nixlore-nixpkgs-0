From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] casacore: init at 3.7.1
Date: Fri, 14 Nov 2025 00:48:05 +0000
Message-ID: <459919.c3530342971@nixpkgs.nixlore.dev>
In-Reply-To: <459919@nixpkgs.nixlore.dev>
References: <459919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459919#issuecomment-3530342971
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review @ethancedwards8. I also swapped openblas to `blas` and `lapack` as I have now read that that is more proper to allow for swapping the blas backends with overrides.
