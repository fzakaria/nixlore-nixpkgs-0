From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlsplitter: init at 0.2.0
Date: Sun, 09 Nov 2025 10:24:28 +0000
Message-ID: <459971.c3507908123@nixpkgs.nixlore.dev>
In-Reply-To: <459971@nixpkgs.nixlore.dev>
References: <459971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459971#issuecomment-3507908123
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is how it's supposed to be done in nixpkgs, but since the derivations are nearly identical to your other ZL PRs (#459969, #459902) and my review comments apply to those as well, would it make sense to make this a namespace instead of repeating so much code?
