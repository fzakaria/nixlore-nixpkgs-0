From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pingvin-share: mark as EOL
Date: Fri, 07 Nov 2025 15:18:46 +0000
Message-ID: <426035.c3503147173@nixpkgs.nixlore.dev>
In-Reply-To: <426035@nixpkgs.nixlore.dev>
References: <426035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426035#issuecomment-3503147173
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pingvin-share is now also failing to build on Hydra: https://hydra.nixos.org/build/311660333/nixlog/1

It might make sense to drop this package (and module) completely.

Relevant to ZHF: #457852
