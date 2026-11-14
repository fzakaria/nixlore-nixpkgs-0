From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sat, 14 Nov 2026 23:34:09 +0000
Message-ID: <588386.r5907861138@nixpkgs.nixlore.dev>
In-Reply-To: <588386@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#pullrequestreview-5907861138
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overall, yes please. we do not like trying to mentally diff the two, sometimes three, different go derivations. a few comments on implementation details of this.
