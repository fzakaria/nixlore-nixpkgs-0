From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: fix `-fwasm-exceptions` link failure
Date: Tue, 25 Aug 2026 13:23:46 +0000
Message-ID: <556385.c5411029369@nixpkgs.nixlore.dev>
In-Reply-To: <556385@nixpkgs.nixlore.dev>
References: <556385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556385#issuecomment-5411029369
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a good way to add a test to avoid this regression in the future? It’d be nice to test that building with the flag works.
