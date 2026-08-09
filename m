From: "fractal-l" <fractal-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayugram-desktop: 6.7.8 -> 7.0.9
Date: Sun, 09 Aug 2026 13:18:26 +0000
Message-ID: <550776.c5231721870@nixpkgs.nixlore.dev>
In-Reply-To: <550776@nixpkgs.nixlore.dev>
References: <550776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550776#issuecomment-5231721870
X-GitHub-Login: fractal-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, thats because there was bug in [codegen](https://github.com/AyuGram/codegen/pull/3)
we should pin it to commit `db3b9891cb0b04ebb7d8c0e71ada3bcc669b910a`, where submodule was updated
