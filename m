From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: skip extent test with profiling enabled
Date: Mon, 13 Jul 2026 22:20:42 +0000
Message-ID: <540203.c4963326817@nixpkgs.nixlore.dev>
In-Reply-To: <540203@nixpkgs.nixlore.dev>
References: <540203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540203#issuecomment-4963326817
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha. Could use a `passthru.tests`. (And a real `.override` flag, ideally…)
