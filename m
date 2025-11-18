From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: switch back to llvm_21 for aarch64-darwin
Date: Tue, 18 Nov 2025 03:16:38 +0000
Message-ID: <462094.c3544843737@nixpkgs.nixlore.dev>
In-Reply-To: <462094@nixpkgs.nixlore.dev>
References: <462094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462094#issuecomment-3544843737
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that firefox built from this branch no longer crashes on opening `github.com` while being compiled with LLVM 21.
