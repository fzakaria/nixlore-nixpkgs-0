From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: 1.25.0 -> 1.26.0
Date: Wed, 24 Jun 2026 17:53:17 +0000
Message-ID: <503256.c4792171543@nixpkgs.nixlore.dev>
In-Reply-To: <503256@nixpkgs.nixlore.dev>
References: <503256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503256#issuecomment-4792171543
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sithlord48 I've made a fix in https://github.com/NixOS/nixpkgs/pull/535028 <-- @flacks if you can approve, then we'll need someone to rebase this r-ryantm MR, and we should be good to go.

@flacks I've also opened https://github.com/NixOS/nixpkgs/pull/535029, as Deskflow can run on macOS, and limiting `meta.platforms` to Linux is limiting.

Cheers.
