From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pspy: init at 1.2.1
Date: Sun, 30 Nov 2025 05:12:01 +0000
Message-ID: <465624.r3520941541@nixpkgs.nixlore.dev>
In-Reply-To: <465624@nixpkgs.nixlore.dev>
References: <465624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465624#pullrequestreview-3520941541
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a lot for the improvement on the package.

LGTM,

Commit hash issue is fixed, hash is carried in the version log,

Tested the binary under aarch64 as well, confirmed functional for 32{s,} bits and 64{s,} bits on ARMv7
And tested also functional on x86_64-linux all the binaries too.

Reviewed-by: AkechiShiro <AkechiShiro@users.noreply.github.com>
