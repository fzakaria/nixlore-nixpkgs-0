From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-checkpoint: 4.3.0 -> 4.3.1
Date: Tue, 03 Nov 2026 18:07:35 +0000
Message-ID: <582431.c6611736887@nixpkgs.nixlore.dev>
In-Reply-To: <582431@nixpkgs.nixlore.dev>
References: <582431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582431#issuecomment-6611736887
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mmcv` breakage comes from a C compilation error when building the torch extensions. Unrelated to this update.
