From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 15 Jan 2026 21:41:48 +0000
Message-ID: <446307.c3757010840@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3757010840
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj

I'm somehow not able to rebase https://tornaxo7.de/emojis/monkaW.png

I did
```
# To let you know what `upstream` is on my system
# >  gr get-url upstream
# git@github.com:NixOS/nixpkgs.git

git fetch upstream --depth 1
git rebase -i upstream/master
---
pick f03c19a69e95 # Merge pull request #2 from gaelj/crowdsec-refactor-add-plugins
```
https://tornaxo7.de/emojis/sadge.png Should I just copy the files, reset hard and move the files back in?
