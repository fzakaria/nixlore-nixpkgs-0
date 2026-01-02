From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/vm: Fix missing sleep command
Date: Fri, 02 Jan 2026 15:12:04 +0000
Message-ID: <476230.r3623321181@nixpkgs.nixlore.dev>
In-Reply-To: <476230@nixpkgs.nixlore.dev>
References: <476230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476230#pullrequestreview-3623321181
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oops! My bad.

I do wonder why adding the (apparently broken) sleep fixes the build for me. Probably just by sheer luck it happens to have created the sockets fast enough on that run...

Reviewed-by: nbdd0121 <nbdd0121@users.noreply.github.com>
