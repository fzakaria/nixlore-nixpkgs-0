From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llrCUDA: init at 4.0.0
Date: Mon, 06 Apr 2026 20:03:26 +0000
Message-ID: <491184.c4194689569@nixpkgs.nixlore.dev>
In-Reply-To: <491184@nixpkgs.nixlore.dev>
References: <491184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491184#issuecomment-4194689569
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker Thanks for the review.
The `autoPatchelfHook` is needed for gmp to link up.
I would appreciate if this could get merged.
