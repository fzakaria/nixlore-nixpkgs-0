From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpe-ltfs: drop
Date: Thu, 03 Sep 2026 02:40:22 +0000
Message-ID: <553788.c5519508205@nixpkgs.nixlore.dev>
In-Reply-To: <553788@nixpkgs.nixlore.dev>
References: <553788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553788#issuecomment-5519508205
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem with dropping this package is that you will make unreadable the data that users will have written with it.
> 
> 
> 
> I'm not quite sure how to ensure continued access in the face of this.  Let me dig for a day or two.

Found any better solution? Maybe adding knownvuln but keeping the pkg in nixpkgs?
