From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calendr: init at 1.26.0
Date: Mon, 27 Jul 2026 15:35:42 +0000
Message-ID: <496982.c5093385643@nixpkgs.nixlore.dev>
In-Reply-To: <496982@nixpkgs.nixlore.dev>
References: <496982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496982#issuecomment-5093385643
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philocalyst 

```
Please enable `strictDeps = true;` in pkgs/by-name/ca/calendr/package.nix.
```

Add that attribute to your package and it should be good!
