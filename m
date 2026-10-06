From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtsm: 4.7.1 -> 4.8.0
Date: Tue, 06 Oct 2026 06:37:07 +0000
Message-ID: <567705.c6010822061@nixpkgs.nixlore.dev>
In-Reply-To: <567705@nixpkgs.nixlore.dev>
References: <567705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567705#issuecomment-6010822061
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ccicnce113424 why did you close this? AFAIK, libtsm can be upgraded independently of kmscon, so there's no need to tie the two together.

I think we can merge this, and then see what to do with the kmscon PR.
