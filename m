From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] matrix-tuwunel: 1.9.3 -> 1.9.4
Date: Tue, 13 Oct 2026 08:04:20 +0000
Message-ID: <573422.r5500527466@nixpkgs.nixlore.dev>
In-Reply-To: <573422@nixpkgs.nixlore.dev>
References: <573422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573422#pullrequestreview-5500527466
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good and it's a patch release with mostly bugfixes.

I already backported manually to 26.05, deployed to my aarch64 server, checked that everything started fine, and that NeoChat and Element X could send/receive messages.

Reviewed-by: scvalex <scvalex@users.noreply.github.com>
