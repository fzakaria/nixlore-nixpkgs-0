From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSenv: implement extendMkDerivation overriding
Date: Sun, 14 Sep 2025 10:37:42 +0000
Message-ID: <442877.c3289433802@nixpkgs.nixlore.dev>
In-Reply-To: <442877@nixpkgs.nixlore.dev>
References: <442877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442877#issuecomment-3289433802
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @philiptaron 
Seems to do what its supposed to do so far. But i still want to turn the wrapper script into a real bash script and not a huge string interpolation.
