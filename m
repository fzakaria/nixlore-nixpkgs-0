From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcommander: init at 6.1.0
Date: Sun, 06 Dec 2026 16:27:01 +0000
Message-ID: <574321.r6211802978@nixpkgs.nixlore.dev>
In-Reply-To: <574321@nixpkgs.nixlore.dev>
References: <574321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574321#pullrequestreview-6211802978
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

configure prints `WARNING: unrecognized options: --enable-mcterm, --enable-vfs-sftp`; both features are built anyway, so the two flags can be dropped.

Reviewed-by: randomizedcoder <randomizedcoder@users.noreply.github.com>
