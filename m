From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: fix build with forced system libraries
Date: Mon, 09 Nov 2026 18:13:46 +0000
Message-ID: <585169.c6747793143@nixpkgs.nixlore.dev>
In-Reply-To: <585169@nixpkgs.nixlore.dev>
References: <585169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585169#issuecomment-6747793143
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What cache?

My bad, I meant running `nix-collect-garbage -d` to clean up the old store paths and cached build outputs
