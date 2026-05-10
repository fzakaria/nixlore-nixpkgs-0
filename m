From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.py-cid: 0.3.0 -> 0.3.1, python313Packages.py-multiaddr: 0.0.10 -> 0.0.11
Date: Sun, 10 May 2026 11:34:13 +0000
Message-ID: <446766.c4415182298@nixpkgs.nixlore.dev>
In-Reply-To: <446766@nixpkgs.nixlore.dev>
References: <446766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446766#issuecomment-4415182298
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same `py-multiaddr` and similar `py-cid` changes were merged in https://github.com/NixOS/nixpkgs/pull/490445, that is using the existing `py-multihash` package instead of adding `pymultihash`. Currently all of these packages build on master.
