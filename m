From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of libgit2 in Rust crates
Date: Thu, 10 Dec 2026 14:23:55 +0000
Message-ID: <570939.c7589121556@nixpkgs.nixlore.dev>
In-Reply-To: <570939@nixpkgs.nixlore.dev>
References: <570939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570939#issuecomment-7589121556
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

going ahead and closing these issues now. the forced devendoring reached master a month or so ago, and the large majority of the failures have been fixed accordingly. there are likely a few failures still around, but those can simply be fixed as build failures; these tracking issues are no longer effectively doing the "tracking" for that.
