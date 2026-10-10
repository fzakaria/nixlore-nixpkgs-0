From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop redundant rec from mkDerivation
Date: Sat, 10 Oct 2026 16:15:12 +0000
Message-ID: <572516.c6099571862@nixpkgs.nixlore.dev>
In-Reply-To: <572516@nixpkgs.nixlore.dev>
References: <572516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572516#issuecomment-6099571862
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"this" as in "redundant rec"? Not that I am aware of, other than slow migration from `rec` to`finalAttrs`.

https://github.com/NixOS/nixpkgs/pull/119942
https://github.com/NixOS/nixpkgs/issues/293452
