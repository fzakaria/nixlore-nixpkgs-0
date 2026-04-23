From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylitterbot: fix src tag
Date: Thu, 23 Apr 2026 20:40:29 +0000
Message-ID: <512805.r4165792143@nixpkgs.nixlore.dev>
In-Reply-To: <512805@nixpkgs.nixlore.dev>
References: <512805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512805#pullrequestreview-4165792143
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hash checks out:
```
❯ nix-prefetch-github natekspencer pylitterbot --rev 2025.3.2
{
    "owner": "natekspencer",
    "repo": "pylitterbot",
    "rev": "1e2d35b16489b85355a3215669e0a8e6f288a323",
    "hash": "sha256-bFJ6v27yfzMPqZijWCOlgdVS19IKIMqZcq2FjAyMnqo="
}
```

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
