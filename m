From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ImageMagick has heap-buffer-overflow via signed integer overflow in `WriteUHDRImage` when writing UHDR images with large dimensions
Date: Fri, 27 Feb 2026 20:20:01 +0000
Message-ID: <494933.c3974911967@nixpkgs.nixlore.dev>
In-Reply-To: <494933@nixpkgs.nixlore.dev>
References: <494933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494933#issuecomment-3974911967
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handled in #493581 (unstable) and #494115 (25.11)
