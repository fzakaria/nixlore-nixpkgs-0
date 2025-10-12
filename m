From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs
Date: Sun, 12 Oct 2025 01:27:48 +0000
Message-ID: <451196.c3393807333@nixpkgs.nixlore.dev>
In-Reply-To: <451196@nixpkgs.nixlore.dev>
References: <451196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451196#issuecomment-3393807333
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should mention that I already tried changing the sandbox option from `true` to `relaxed`, but the nodejs build still fails (after a looong build time). Alas, I did not ccapture that particular error message. I think it happened during the test phase, but can't be sure.
