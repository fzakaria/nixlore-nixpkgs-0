From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPluginsUpdater: generate plugin licenses
Date: Sun, 26 Apr 2026 17:58:51 +0000
Message-ID: <513747.c4322645802@nixpkgs.nixlore.dev>
In-Reply-To: <513747@nixpkgs.nixlore.dev>
References: <513747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513747#issuecomment-4322645802
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you plan to handle stuff like [tpope/vim-flagship](https://github.com/tpope/vim-flagship?rgh-link-date=2026-04-26T17%3A58%3A07Z) ? The license is briefly mentioned in the README.md to be the same as vim

Would have to be a manual override like some others that don't conform to the normal LICENSE that gets returned from github.
