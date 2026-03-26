From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cantools: 41.2.1 -> 41.3.0
Date: Thu, 26 Mar 2026 19:22:18 +0000
Message-ID: <503516.r4016820377@nixpkgs.nixlore.dev>
In-Reply-To: <503516@nixpkgs.nixlore.dev>
References: <503516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503516#pullrequestreview-4016820377
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval failure:
```

       error: undefined variable 'optional-dependencies'
       at /nix/store/33zp0vdv88r6z66k7639xhhi60185fsi-source/pkgs/development/python-modules/cantools/default.nix:50:6:
           49|   ]
           50|   ++ optional-dependencies.plot;
```
