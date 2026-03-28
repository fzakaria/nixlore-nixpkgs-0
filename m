From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 10.2.2 -> 11.0.0
Date: Sat, 28 Mar 2026 19:02:10 +0000
Message-ID: <502485.r4025899784@nixpkgs.nixlore.dev>
In-Reply-To: <502485@nixpkgs.nixlore.dev>
References: <502485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502485#pullrequestreview-4025899784
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully for `aarch64-darwin` on top of https://github.com/NixOS/nixpkgs/pull/504446, and confirmed that it starts successfully. It does not build without that PR, which is an existing regression from the current `staging-nixos`.
