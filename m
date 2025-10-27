From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clickclick: disable broken test that depends on quoting style of output
Date: Mon, 27 Oct 2025 02:25:52 +0000
Message-ID: <454395.c3449264110@nixpkgs.nixlore.dev>
In-Reply-To: <454395@nixpkgs.nixlore.dev>
References: <454395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454395#issuecomment-3449264110
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR only removes `with lib;` in `meta`. I'm fine with that, but you need to change the PR/commit descs.

Nuts. I made the change from one box and must have pushed from the other. I'll take a look and disable the test again.
