From: "alch-emi" <alch-emi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Sun, 17 May 2026 05:34:31 +0000
Message-ID: <513522.c4469491317@nixpkgs.nixlore.dev>
In-Reply-To: <513522@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522#issuecomment-4469491317
X-GitHub-Login: alch-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

󱥁󱤧󱥔󱤼󱤀󱥩󱤴
󱤘󱤡󱤍#126748󱤧󱤍󱤉󱤎󱥁
󱤴󱥷󱤙󱤉󱥆󱤡󱤴󱥷󱥌󱤉󱤎`kdePackages.fcitx5-chinese-addons`󱥩󱤪󱤤󱤴
󱥨󱤡󱤴󱥌󱤉󱥁󱤡󱥆󱤧󱥉󱥔󱤧󱥔󱤼󱥩󱤴
󱥎󱤴󱤧󱥁󱦝 󱤆󱥁󱤡󱥁󱤧󱥣󱤂
󱤴󱥠󱤉󱥠󱥁󱤙󱤎󱥞
󱤴󱥷󱤉󱥁󱦝 󱤆󱥁󱤊󱤎nixpkgs󱤧󱤖󱥳

This rules, thank you so much!

I think this package might be affected by issue #126748.  I had to add `kdePackages.fcitx5-chinese-addons` to my config before this showed up in fcitx.  That's probably not something that needs to be fixed for this PR though.  Once I made that change it worked great, and I was able to write the above using it!

I hope to see this merged!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513522 --package fcitx5-sitelen-pona`
Commit: `7bf9a36dab5682ace681253deaecdf8a977634db`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fcitx5-sitelen-pona
