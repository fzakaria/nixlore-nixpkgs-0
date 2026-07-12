From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mindustry: 155.4 -> 159.3
Date: Sun, 12 Jul 2026 15:30:20 +0000
Message-ID: <529629.c4951730411@nixpkgs.nixlore.dev>
In-Reply-To: <529629@nixpkgs.nixlore.dev>
References: <529629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529629#issuecomment-4951730411
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably only builds without the sandbox

Confirmed, I was able to successfully build with `sandbox = false` on `darwin-build-box.nix-community.org`.
