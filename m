From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: fix build on Darwin
Date: Sat, 11 Jul 2026 07:23:52 +0000
Message-ID: <540463.c4943532136@nixpkgs.nixlore.dev>
In-Reply-To: <540463@nixpkgs.nixlore.dev>
References: <540463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540463#issuecomment-4943532136
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I believe the root cause of the ld64 crashes should be addressed by https://github.com/NixOS/nixpkgs/pull/536365.
