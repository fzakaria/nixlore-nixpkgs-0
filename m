From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.language-tool-python: 2.9.0 -> 2.9.5
Date: Tue, 11 Nov 2025 20:38:41 +0000
Message-ID: <460751.c3518655606@nixpkgs.nixlore.dev>
In-Reply-To: <460751@nixpkgs.nixlore.dev>
References: <460751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460751#issuecomment-3518655606
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mergebot is scoped only for packages in `pkgs/by-name`
but the failing to detect maintainership is weird, i'm having the same issue https://github.com/NixOS/nixpkgs/pull/460741
