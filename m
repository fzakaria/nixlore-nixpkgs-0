From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-c-http: 0.10.4 -> 0.11.0, aws-c-io: 0.22.0 -> 0.27.2
Date: Sun, 21 Jun 2026 02:43:47 +0000
Message-ID: <531504.r4539114723@nixpkgs.nixlore.dev>
In-Reply-To: <531504@nixpkgs.nixlore.dev>
References: <531504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531504#pullrequestreview-4539114723
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. built both packages on x86_64-linux and aarch64-linux, `.passthru.tests` on x86_64-linux, and all other direct dependents on x86_64-linux. also looked through upstream diffs, and everything seems pretty reasonable.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
