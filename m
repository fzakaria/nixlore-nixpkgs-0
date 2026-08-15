From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutter: apply patch to fix HDR with 50.4
Date: Sat, 15 Aug 2026 18:04:31 +0000
Message-ID: <552942.r4944403364@nixpkgs.nixlore.dev>
In-Reply-To: <552942@nixpkgs.nixlore.dev>
References: <552942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552942#pullrequestreview-4944403364
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `mutter` and `nixosTests.gnome{,-extensions}` build on `x86_64-linux`
- Tested on a fresh GNOME install in a VM (`x86_64-linux`), didn't notice any obvious issues

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
