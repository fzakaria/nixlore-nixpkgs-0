From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Misleading tip from `nixpkgs-ci`: Package maintainers _cannot_ merge PR _without_ involving committers
Date: Thu, 24 Sep 2026 14:34:56 +0000
Message-ID: <566503.c5816200299@nixpkgs.nixlore.dev>
In-Reply-To: <566503@nixpkgs.nixlore.dev>
References: <566503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566503#issuecomment-5816200299
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Tip box is definitely misleading, it implies that 2 maintainers may merge the PR. 
```
Maintainers eligible to merge are:
    bolasblack
    vringar
```
The hint message should only be triggered if the third condition is fulfilled.
