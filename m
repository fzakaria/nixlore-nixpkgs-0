From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/rosetta: Perserve ArgvZero to fix python virtualenv creation
Date: Wed, 19 Nov 2025 06:46:53 +0000
Message-ID: <463106.c3551051816@nixpkgs.nixlore.dev>
In-Reply-To: <463106@nixpkgs.nixlore.dev>
References: <463106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463106#issuecomment-3551051816
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure if this can be considered virtualenv-specific…

Arguably this is fine given the other commits that remove the NIX_* stuff mention venvs.
