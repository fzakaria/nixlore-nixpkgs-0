From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] level-zero: Fix NixOS GPU driver lookup
Date: Wed, 20 Aug 2025 23:28:12 +0000
Message-ID: <432446.r3138551577@nixpkgs.nixlore.dev>
In-Reply-To: <432446@nixpkgs.nixlore.dev>
References: <432446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432446#pullrequestreview-3138551577
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for sake of grep-discoverability, could you use the `setupHook = ./setup-hook.sh;` pattern?
