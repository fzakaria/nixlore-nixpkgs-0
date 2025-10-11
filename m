From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix cmake 4 failure on arrow-cpp
Date: Sat, 11 Oct 2025 21:07:32 +0000
Message-ID: <451124.c3393659399@nixpkgs.nixlore.dev>
In-Reply-To: <451124@nixpkgs.nixlore.dev>
References: <451124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451124#issuecomment-3393659399
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/pull/451118 from a few minutes ago :)

CMake 4 is in `master` now, so `staging` is probably the wrong target branch here?
