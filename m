From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kata-runtime: make the package updateable by nixpkgs-update
Date: Mon, 21 Sep 2026 22:16:48 +0000
Message-ID: <565277.c5768281303@nixpkgs.nixlore.dev>
In-Reply-To: <565277@nixpkgs.nixlore.dev>
References: <565277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565277#issuecomment-5768281303
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes I can see that, the question was how it figures out which sub-package hashes to update in the code. I tried running it and it did the right thing, so LGTM.
