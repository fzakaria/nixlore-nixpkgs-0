From: "kornholi" <kornholi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foundationdb: fix build, 7.3.42 -> 7.3.68
Date: Wed, 24 Dec 2025 04:44:59 +0000
Message-ID: <469534.c3688665561@nixpkgs.nixlore.dev>
In-Reply-To: <469534@nixpkgs.nixlore.dev>
References: <469534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469534#issuecomment-3688665561
X-GitHub-Login: kornholi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. It's a long build, but mine on aarch64 didn't go past ~13GB with the same concurrency as ofborg (8). Can we retry it without a dummy change?
