From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/initrd: Check MODULES accurately
Date: Sun, 03 May 2026 23:05:22 +0000
Message-ID: <512636.r4216959600@nixpkgs.nixlore.dev>
In-Reply-To: <512636@nixpkgs.nixlore.dev>
References: <512636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512636#pullrequestreview-4216959600
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense. Thanks for the write up!

@Ma27 is working on making the kernel derivations much nicer. I can image this would also solve the problem of asserting properties of the kernel at eval time.

Reviewed-by: nikstur <nikstur@users.noreply.github.com>
