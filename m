From: "3j14" <3j14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Tue, 23 Jun 2026 07:13:15 +0000
Message-ID: <533880.c4776674612@nixpkgs.nixlore.dev>
In-Reply-To: <533880@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#issuecomment-4776674612
X-GitHub-Login: 3j14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

I tried building on aarch64-linux using binfmt emulation but some tests were failing. I can investigate some more on the weekend but I think for now with x86_64 this should be fine.

Only now I noticed that there is #391076, which can probably be closed once this PR is merged.
