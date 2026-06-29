From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] grafana-loki: 3.7.2 -> 3.7.3
Date: Mon, 29 Jun 2026 16:00:01 +0000
Message-ID: <536705.r4593387339@nixpkgs.nixlore.dev>
In-Reply-To: <536705@nixpkgs.nixlore.dev>
References: <536705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536705#pullrequestreview-4593387339
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```shellSession
$ nix-build -A grafana-loki.tests
/nix/store/rx0bh5vf6fvx33m3cjfg2plfcqy3hnwp-vm-test-run-loki
/nix/store/kzl56v4x6qzn9p2a9rnb6whrrxkwd0l8-grafana-loki-3.7.3-test-version
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
