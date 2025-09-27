From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 27 Sep 2025 18:52:27 +0000
Message-ID: <431820.c3341977676@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3341977676
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will say, if it is gonna be different, I would rather not have the illusion of similarity that doesn't actually exist :). Put differently, while I still think we can make a good `lib` vs `bin` split that is true across all platforms, if we don't do that, I do like something like `Program Files` for not reusing a name (like `bin`) but with different semantics.
