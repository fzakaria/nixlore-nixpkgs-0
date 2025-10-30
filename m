From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dep-scan: update vdb assets
Date: Thu, 30 Oct 2025 20:09:27 +0000
Message-ID: <457080.c3469903288@nixpkgs.nixlore.dev>
In-Reply-To: <457080@nixpkgs.nixlore.dev>
References: <457080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457080#issuecomment-3469903288
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix build -f . nixosTests.dep-scan --print-out-paths --no-link
/nix/store/mq263lh5g3c1382r8d7zdxnx1jm7cwj0-vm-test-run-owasp-dep-scan-test
```
