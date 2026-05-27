From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaec: 1.1.6 -> 1.1.7
Date: Wed, 27 May 2026 00:04:25 +0000
Message-ID: <522876.r4368404321@nixpkgs.nixlore.dev>
In-Reply-To: <522876@nixpkgs.nixlore.dev>
References: <522876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522876#pullrequestreview-4368404321
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified that the github hash matches the gitlab one:
```
❯ nix-prefetch-github Deutsches-Klimarechenzentrum libaec --rev v1.1.7
{
    "owner": "Deutsches-Klimarechenzentrum",
    "repo": "libaec",
    "rev": "0c4c01463d2c64a112a61271d317b74efb660608",
    "hash": "sha256-aBm+CXCq7sdJb6Qq9sNuTzNj0nRwTJI20HsqUg1Qi/8="
}
```

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
