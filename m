From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] various: migrate pkgs/games to by-name/
Date: Tue, 28 Oct 2025 22:54:05 +0000
Message-ID: <455402.c3458874131@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402#issuecomment-3458874131
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you drop `stuntrally` and `duckmarines`? They are handled more thoroughly  by https://github.com/NixOS/nixpkgs/pull/445054 and https://github.com/NixOS/nixpkgs/pull/447796, and this will cause conflicts.
