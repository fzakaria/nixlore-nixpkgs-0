From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.62.1 -> 1.63.0
Date: Tue, 15 Sep 2026 18:32:16 +0000
Message-ID: <563645.c5685874794@nixpkgs.nixlore.dev>
In-Reply-To: <563645@nixpkgs.nixlore.dev>
References: <563645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563645#issuecomment-5685874794
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python and mcp packages must be updated along with JS playwright, if nothing was changed in their build process then this script should update all of them https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/playwright/update.sh
