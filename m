From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Fri, 08 May 2026 06:21:40 +0000
Message-ID: <501286.c4403991259@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4403991259
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could've spent some work on splitting the mass-rebuild parts from this PR and merging only those so far, but I was optimistic.  We have two weeks before this reaches master.  In the worst case we can do the splitting later and revert whatever is necessary to keep GNOME working, even if whole would go back to 49.
