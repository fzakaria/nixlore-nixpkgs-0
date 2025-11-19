From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: fix build
Date: Wed, 19 Nov 2025 17:41:08 +0000
Message-ID: <463227.c3553930394@nixpkgs.nixlore.dev>
In-Reply-To: <463227@nixpkgs.nixlore.dev>
References: <463227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463227#issuecomment-3553930394
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matteo-pacini 
```
Worker terminated due to reaching memory limit: JS heap out of memory
```

So I disable eslint to reduce js memory
