From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lilex: use installFonts
Date: Wed, 03 Jun 2026 22:53:30 +0000
Message-ID: <513590.r4423358049@nixpkgs.nixlore.dev>
In-Reply-To: <513590@nixpkgs.nixlore.dev>
References: <513590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513590#pullrequestreview-4423358049
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
eza --tree result*/
 result/
└──  share/
    └──  fonts/
        ├──  opentype/
        │   ├──  Lilex-Bold.otf
        │   ├──  Lilex-BoldItalic.otf
        │   ├──  Lilex-ExtraLight.otf
        │   ├──  Lilex-ExtraLightItalic.otf
        │   ├──  Lilex-Italic.otf
        │   ├──  Lilex-Light.otf
        │   ├──  Lilex-LightItalic.otf
        │   ├──  Lilex-Medium.otf
        │   ├──  Lilex-MediumItalic.otf
        │   ├──  Lilex-Regular.otf
        │   ├──  Lilex-SemiBold.otf
        │   ├──  Lilex-SemiBoldItalic.otf
        │   ├──  Lilex-Thin.otf
        │   └──  Lilex-ThinItalic.otf
        └──  truetype/
            ├──  Lilex-Bold.ttf
            ├──  Lilex-BoldItalic.ttf
            ├──  Lilex-ExtraLight.ttf
            ├──  Lilex-ExtraLightItalic.ttf
            ├──  Lilex-Italic.ttf
            ├──  Lilex-Italic[wght].ttf
            ├──  Lilex-Light.ttf
            ├──  Lilex-LightItalic.ttf
            ├──  Lilex-Medium.ttf
            ├──  Lilex-MediumItalic.ttf
            ├──  Lilex-Regular.ttf
            ├──  Lilex-SemiBold.ttf
            ├──  Lilex-SemiBoldItalic.ttf
            ├──  Lilex-Thin.ttf
            ├──  Lilex-ThinItalic.ttf
            └──  Lilex[wght].ttf
 result-1-webfont/
└──  share/
    └──  fonts/
        └──  woff2/
            ├──  Lilex-Bold.woff2
            ├──  Lilex-BoldItalic.woff2
            ├──  Lilex-ExtraLight.woff2
            ├──  Lilex-ExtraLightItalic.woff2
            ├──  Lilex-Italic.woff2
            ├──  Lilex-Italic[wght].woff2
            ├──  Lilex-Light.woff2
            ├──  Lilex-LightItalic.woff2
            ├──  Lilex-Medium.woff2
            ├──  Lilex-MediumItalic.woff2
            ├──  Lilex-Regular.woff2
            ├──  Lilex-SemiBold.woff2
            ├──  Lilex-SemiBoldItalic.woff2
            ├──  Lilex-Thin.woff2
            ├──  Lilex-ThinItalic.woff2
            └──  Lilex[wght].woff2

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
