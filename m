From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1.3 -> 1.1.4
Date: Mon, 09 Nov 2026 21:29:14 +0000
Message-ID: <568665.c6751944324@nixpkgs.nixlore.dev>
In-Reply-To: <568665@nixpkgs.nixlore.dev>
References: <568665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568665#issuecomment-6751944324
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc the issue occurred at startup in this particular case, though startup working doesn't mean coin3d actually renders 3d models. We had multiple bugs in the past where the UI would seem to work, except for actually displaying anything.
