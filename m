From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `amazon-q-cli`: possible wrong upstream source
Date: Wed, 13 Aug 2025 19:55:30 +0000
Message-ID: <433445.c3185461369@nixpkgs.nixlore.dev>
In-Reply-To: <433445@nixpkgs.nixlore.dev>
References: <433445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433445#issuecomment-3185461369
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow. yeah, I'm confused on the differences between these two repos now that they both have same version releases.

We can try to flip the Nix package source back to `aws/amazon-q-developer-cli` and see if that works. WDYT?
