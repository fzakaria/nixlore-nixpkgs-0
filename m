From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unsloth: fix build on aarch64-darwin
Date: Fri, 24 Jul 2026 02:13:03 +0000
Message-ID: <513504.c5065471248@nixpkgs.nixlore.dev>
In-Reply-To: <513504@nixpkgs.nixlore.dev>
References: <513504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513504#issuecomment-5065471248
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 seems triton supports mac, so may be better solution is to enable triton and else on macs https://github.com/NixOS/nixpkgs/pull/513735 . so unfortunately, even after all PR comments fix, PR was not merged. so i went with other tools more friendly to mac users and of less endless bureaucracy nixpkgs are these days
