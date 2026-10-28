From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocl: 7.1 -> 7.2
Date: Wed, 28 Oct 2026 18:39:59 +0000
Message-ID: <579415.c6477489977@nixpkgs.nixlore.dev>
In-Reply-To: <579415@nixpkgs.nixlore.dev>
References: <579415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579415#issuecomment-6477489977
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said, we should really fix the LLVM cmake files to point to the correct paths even if the packages are split. Not sure how much effort / value fixing llvm-config would be.
