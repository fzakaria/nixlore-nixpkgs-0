From: "mrdavidlaing" <mrdavidlaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.36.1 -> 1.37.0
Date: Thu, 11 Dec 2025 21:33:35 +0000
Message-ID: <469979.c3643874027@nixpkgs.nixlore.dev>
In-Reply-To: <469979@nixpkgs.nixlore.dev>
References: <469979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469979#issuecomment-3643874027
X-GitHub-Login: mrdavidlaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

✅ Additional testing completed:

```
nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix -A test
```

Build succeeded: `/nix/store/bahjyh1qlsyxv113gndn6w9pr3ksd5xw-test-bootstrap-tools`
