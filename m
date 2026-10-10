From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stockfish: 18.0 -> 19.0
Date: Sat, 10 Oct 2026 06:58:03 +0000
Message-ID: <572366.c6094885730@nixpkgs.nixlore.dev>
In-Reply-To: <572366@nixpkgs.nixlore.dev>
References: <572366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572366#issuecomment-6094885730
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.stockfish was added two months ago in https://github.com/NixOS/nixpkgs/pull/434628.

Upstream development at https://github.com/py-stockfish/stockfish seems inactive for the last four months.
I am not sure about vendoring an old stockfish version only for python3Packages.stockfish.
