From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.11.0 -> 25.12.0
Date: Sun, 07 Dec 2025 11:08:39 +0000
Message-ID: <468623.r3549223829@nixpkgs.nixlore.dev>
In-Reply-To: <468623@nixpkgs.nixlore.dev>
References: <468623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468623#pullrequestreview-3549223829
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests succeed:

```
# nix-build -A nixosTests.actual
[...]
(finished: cleanup, in 0.01 seconds)
/nix/store/xpsdhz0ha1nlvwi20yprsr922p7liv5w-vm-test-run-actual
```

Reviewed-by: oddlama <oddlama@users.noreply.github.com>
