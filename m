From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: remove uv.lock, use nixpkgs versions of python deps
Date: Wed, 11 Mar 2026 11:26:38 +0000
Message-ID: <498788.r3928899727@nixpkgs.nixlore.dev>
In-Reply-To: <498788@nixpkgs.nixlore.dev>
References: <498788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498788#pullrequestreview-3928899727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much!
I wonder if we can build the structure inside pyenv using symlinks rather than having uv do so from wheels.
