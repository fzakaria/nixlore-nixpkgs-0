From: "igorjakus" <igorjakus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 2.6.22 -> 3.0.12
Date: Tue, 07 Apr 2026 19:37:39 +0000
Message-ID: <507403.c4201723731@nixpkgs.nixlore.dev>
In-Reply-To: <507403@nixpkgs.nixlore.dev>
References: <507403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507403#issuecomment-4201723731
X-GitHub-Login: igorjakus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM!
- x86_64-linux
- used  `NIXPKGS_ALLOW_UNFREE=1 nix run github:Zaczero/nixpkgs/code-cursor-3#code-cursor --impure`  so i can test this PR fast
- tested "Agents Window" (new feature)
