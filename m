From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpid-cpp: fix build by adding -std=gcc++17
Date: Sat, 03 Oct 2026 15:55:16 +0000
Message-ID: <569433.c5970801442@nixpkgs.nixlore.dev>
In-Reply-To: <569433@nixpkgs.nixlore.dev>
References: <569433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569433#issuecomment-5970801442
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would a compile flag like `-std=c++17` or `-std=gnu++17 perhaps work instead?

Actually yes, though I could have sworn not yesterday... Is one preferred over the other here?
