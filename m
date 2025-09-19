From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: set CC env variable in wrapper
Date: Fri, 19 Sep 2025 19:12:44 +0000
Message-ID: <442368.c3313489133@nixpkgs.nixlore.dev>
In-Reply-To: <442368@nixpkgs.nixlore.dev>
References: <442368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442368#issuecomment-3313489133
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, actually, there are [4 cases](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22set-default%20CC%22&type=code) where we do wrap the compilers; do you think those are mistakes as well, or is there something different?
