From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 14 Feb 2026 18:37:45 +0000
Message-ID: <446307.c3902334193@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3902334193
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But really, is it really worthwile to allow cscli setup in NixOS ?

Depending on what is necessary and what not, I'd say https://emojis.tornaxo7.de/peepoNo.png because, if I understand it correctly, you are mainly supposed to declare your system anyhow.
Unless there's something which you are only able to do with `cscli setup` and not with the config file, I'd say we can ignore that https://emojis.tornaxo7.de/thonk.png

Regarding the authentification: I have no idea yet on how to fix that https://emojis.tornaxo7.de/hideThePain.png
