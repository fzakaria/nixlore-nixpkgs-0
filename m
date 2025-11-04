From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] signal-desktop: 7.76.0 -> 7.77.1
Date: Tue, 04 Nov 2025 06:21:42 +0000
Message-ID: <458068.r3414231290@nixpkgs.nixlore.dev>
In-Reply-To: <458068@nixpkgs.nixlore.dev>
References: <458068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458068#pullrequestreview-3414231290
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
# on x86_64-linux
nix build -f . nixosTests.signal-desktop
/nix/store/anl3aqpv4cnzain11zz9qmscfyr0h2r0-vm-test-run-signal-desktop
```

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
