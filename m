From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_23: 23.1.6 -> 23.1.7
Date: Tue, 08 Dec 2026 11:15:58 +0000
Message-ID: <596400.r6239319285@nixpkgs.nixlore.dev>
In-Reply-To: <596400@nixpkgs.nixlore.dev>
References: <596400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596400#pullrequestreview-6239319285
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

upstream commit logs look safe. after rebasing onto staging-next/staging merge-base, built `llvmPackages_23` on x86_64-linux. also built `rustc` and used some rust programs just fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
