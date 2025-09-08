From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: fix wasm bins with hyphenated names
Date: Mon, 08 Sep 2025 10:37:38 +0000
Message-ID: <437229.r3195951972@nixpkgs.nixlore.dev>
In-Reply-To: <437229@nixpkgs.nixlore.dev>
References: <437229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437229#pullrequestreview-3195951972
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally the order of the commits would be swapped, so there isn't an intermediate state where the tests fail.
