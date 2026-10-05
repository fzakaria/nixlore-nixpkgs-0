From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: 5.9.0 -> 5.10.0
Date: Mon, 05 Oct 2026 21:44:44 +0000
Message-ID: <557874.r5420948918@nixpkgs.nixlore.dev>
In-Reply-To: <557874@nixpkgs.nixlore.dev>
References: <557874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557874#pullrequestreview-5420948918
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelog looks good. built `aws-lc` and `aws-lc.tests` on all three major platforms, where it seems fine. also tested some very basic usage of the binaries (e.g. `bssl speed`) on x86_64-linux.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
