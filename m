From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjxl/jpegli: File conflict for 'benchmark_xl'
Date: Sat, 20 Jun 2026 10:20:28 +0000
Message-ID: <533459.c4757324498@nixpkgs.nixlore.dev>
In-Reply-To: <533459@nixpkgs.nixlore.dev>
References: <533459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533459#issuecomment-4757324498
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made PR #533572 which fixes this, and will also be correct once the mentioned https://github.com/google/jpegli/commit/650ac0f19ec647cc4fcd856ba1f13c2bf976cc2d lands.
