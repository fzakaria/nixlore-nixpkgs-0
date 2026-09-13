From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/nav: split sidebar into {guides,reference}
Date: Sun, 13 Sep 2026 16:11:57 +0000
Message-ID: <560900.rc4000111037@nixpkgs.nixlore.dev>
In-Reply-To: <560900.patch.97198b5e5afe@nixpkgs.nixlore.dev>
References: <560900@nixpkgs.nixlore.dev> <560900.patch.97198b5e5afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560900#discussion_r4000111037
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/nav.json b/doc/nav.json
> @@ -40,668 +40,662 @@
> [...]
> -          "file": "development/opening-issues.chapter.md"
> -        }
> -      ]
> -    },
> -    {
> -      "label": "Contributing to Nixpkgs",
> -      "id": "part-contributing",
> +      "label": "Reference",

I'm undecided if it should be "Reference" (singular) or "References" (plural), your call @hsjobeki
