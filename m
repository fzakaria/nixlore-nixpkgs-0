From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-nippou: init at 4.2.42
Date: Wed, 17 Dec 2025 20:24:32 +0000
Message-ID: <471785.c3667023864@nixpkgs.nixlore.dev>
In-Reply-To: <471785@nixpkgs.nixlore.dev>
References: <471785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471785#issuecomment-3667023864
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay now squash all package-related commits into one and should be good to go

```bash
git reset --soft 1540d8e90fab892c9268e2dfe6e868b199f67303
git commit --amend --no-edit
git push --force
```
