From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Tue, 25 Aug 2026 02:52:03 +0000
Message-ID: <513864.c5404436233@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5404436233
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With all additional PRs collected, we have fully green run.

@SuperSandro2000 while I was working on this PR, I hit this nixos test failure once: https://gist.github.com/booxter/fb80d2cb3d8032703a199bd11e16fe99 which seems similar to https://github.com/NixOS/nixpkgs/issues/419274 but evidently still not fixed even though the bug was closed. FYI
