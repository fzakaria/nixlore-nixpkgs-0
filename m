From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.cloudlog: migrate to systemd-nspawn
Date: Mon, 24 Aug 2026 19:16:07 +0000
Message-ID: <555650.r5011643146@nixpkgs.nixlore.dev>
In-Reply-To: <555650@nixpkgs.nixlore.dev>
References: <555650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555650#pullrequestreview-5011643146
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Cannot build '/nix/store/xgxxqcicwh5p9c5dvz5lm5fgc2fs01zq-container-test-run-cloudlog.drv'.
       Reason: missing system features
       Required features: {kvm, nixos-test, uid-range}
       Available features: {benchmark, big-parallel, kvm, nixos-test}
```
