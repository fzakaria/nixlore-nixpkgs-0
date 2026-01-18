From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustup
Date: Sun, 18 Jan 2026 13:12:05 +0000
Message-ID: <470496.c3765278527@nixpkgs.nixlore.dev>
In-Reply-To: <470496@nixpkgs.nixlore.dev>
References: <470496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470496#issuecomment-3765278527
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue recently but it seems like it's fixed, and I can fetch rustup from the cache without building: https://github.com/NixOS/nixpkgs/pull/472527#issuecomment-3764467176. I'll close, but reopen if it reoccurs.
