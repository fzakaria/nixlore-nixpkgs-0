From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Sat, 26 Sep 2026 16:43:00 +0000
Message-ID: <559244.c5848001131@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5848001131
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are listed as passthru.tests, i'd like to run those passthru tests conveniently on aarch64-linux and can't

Sure but that's a separate concern: (1) it wasn't changed by this PR and (2) we should target changes to the list of tests to master so in no case does it make sense to address here.
