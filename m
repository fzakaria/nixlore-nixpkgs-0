From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2: error when processing prints
Date: Tue, 09 Sep 2025 18:43:30 +0000
Message-ID: <440634.c3271875974@nixpkgs.nixlore.dev>
In-Reply-To: <440634@nixpkgs.nixlore.dev>
References: <440634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440634#issuecomment-3271875974
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it used to work on NixOS, the last major change was https://github.com/NixOS/nixpkgs/commit/6a289bafb98fa8e38cbd3614c9f460cb8ab17eba - but that was a while ago. Might still be worth trying to build a version before that change.
