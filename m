From: "EclStas" <EclStas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Wed, 22 Oct 2025 22:00:08 +0000
Message-ID: <454660.c3434331668@nixpkgs.nixlore.dev>
In-Reply-To: <454660@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#issuecomment-3434331668
X-GitHub-Login: EclStas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect we're going to run into this issue: https://github.com/chipsec/chipsec/issues/2563 
I'm hoping `nixpkgs-review` will be be able to help identify which kernel versions we might have to mark as "broken".

Edit: this has now been fixed in chipsec 1.13.17! Updated to that version.
