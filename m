From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] namecoind: 28.0 -> 31.0
Date: Tue, 21 Jul 2026 18:45:53 +0000
Message-ID: <537950.r4747986033@nixpkgs.nixlore.dev>
In-Reply-To: <537950@nixpkgs.nixlore.dev>
References: <537950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537950#pullrequestreview-4747986033
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

       error: undefined variable 'lukas-sgx'
       at /nix/store/ygaci33yasjaz5nhjm10r8zx8ys9a0y5-source/pkgs/by-name/na/namecoind/package.nix:77:21:
           76|     license = lib.licenses.mit;
           77|     maintainers = [ lukas-sgx ];
             |                     ^
           78|     platforms = lib.platforms.linux;
```
