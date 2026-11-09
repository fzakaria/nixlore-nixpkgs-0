From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-next-26.05] openssh: fix build with linkOpenssl = false
Date: Mon, 09 Nov 2026 17:25:42 +0000
Message-ID: <585574.c6746725274@nixpkgs.nixlore.dev>
In-Reply-To: <585574@nixpkgs.nixlore.dev>
References: <585574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585574#issuecomment-6746725274
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.openssh` passes on x86_64-linux.
