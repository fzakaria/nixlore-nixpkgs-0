From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] line-awesome: use installFonts
Date: Wed, 03 Jun 2026 22:48:25 +0000
Message-ID: <513559.r4423340851@nixpkgs.nixlore.dev>
In-Reply-To: <513559@nixpkgs.nixlore.dev>
References: <513559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513559#pullrequestreview-4423340851
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
eza --tree result/ result-webfont/
 result/
└──  share/
    └──  fonts/
        └──  truetype/
            ├──  la-brands-400.ttf
            ├──  la-regular-400.ttf
            └──  la-solid-900.ttf
 result-webfont/
└──  share/
    └──  fonts/
        ├──  woff/
        │   ├──  la-brands-400.woff
        │   ├──  la-regular-400.woff
        │   └──  la-solid-900.woff
        └──  woff2/
            ├──  la-brands-400.woff2
            ├──  la-regular-400.woff2
            └──  la-solid-900.woff2

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
