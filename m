From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.21.0 -> 2.22.0
Date: Mon, 07 Dec 2026 13:53:42 +0000
Message-ID: <595805.c7484189899@nixpkgs.nixlore.dev>
In-Reply-To: <595805@nixpkgs.nixlore.dev>
References: <595805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595805#issuecomment-7484189899
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for the patch.  python314Packages.tensorflow-bin doesn't  evaluate without this patch, and for some reasons it blocks nixpkgs-review execution for every package this package depends on (I've opened https://github.com/Mic92/nixpkgs-review/issues/733). Any chance this can be merged soon?
