From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `llama-swap` on `x86_64-darwin` (failing test)
Date: Thu, 09 Oct 2025 15:41:28 +0000
Message-ID: <449171.c3386370627@nixpkgs.nixlore.dev>
In-Reply-To: <449171@nixpkgs.nixlore.dev>
References: <449171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449171#issuecomment-3386370627
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this error today too. And I've found that it's intermittent. There are times when the build does complete and the tests pass.
