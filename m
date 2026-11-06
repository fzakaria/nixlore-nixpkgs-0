From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-synapse-compress-state: fix build
Date: Fri, 06 Nov 2026 14:27:23 +0000
Message-ID: <583859.r5801508811@nixpkgs.nixlore.dev>
In-Reply-To: <583859@nixpkgs.nixlore.dev>
References: <583859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583859#pullrequestreview-5801508811
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

don't use this program (so haven't tested runtime), but diff looks good, build looks good, binaries run, and links to libjemalloc.so correctly.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
