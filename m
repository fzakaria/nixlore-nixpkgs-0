From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ffmpeg: enable MinGW cross-compilation
Date: Sun, 04 Jan 2026 07:24:31 +0000
Message-ID: <476638.r3624862073@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638#pullrequestreview-3624862073
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is way too many intrusive hacks and non‐upstreamed patches for a low‐tier platform without CI coverage. Please try to find upstreamable cross‐platform fixes. It’s also not a Nixpkgs goal to match MSYS2 packaging exactly.
