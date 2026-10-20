From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] xen: patch with XSAs 515-520
Date: Tue, 20 Oct 2026 22:47:22 +0000
Message-ID: <575769.c6303492222@nixpkgs.nixlore.dev>
In-Reply-To: <575769@nixpkgs.nixlore.dev>
References: <575769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575769#issuecomment-6303492222
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's my bad. I was not supposed to apply [XSA-514](https://xenbits.xenproject.org/xsa/advisory-514.html), as that only affects 4.22 and above.
