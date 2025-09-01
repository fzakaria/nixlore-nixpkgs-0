From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: holos: build failure in restricted environment (Darwin)
Date: Mon, 01 Sep 2025 02:45:51 +0000
Message-ID: <438457.c3240708199@nixpkgs.nixlore.dev>
In-Reply-To: <438457@nixpkgs.nixlore.dev>
References: <438457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438457#issuecomment-3240708199
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW this issue potentially affects those running something like nixpkgs-review on any of the package's dependency. (Which is how I triggered it.)

Oh I see. Many apologies for this. We should definitely get it fixed. Jeff just created the release of `0.104.2` so we will get it into #439037 .
