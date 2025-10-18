From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix venv creation
Date: Sat, 18 Oct 2025 17:07:49 +0000
Message-ID: <442540.c3418667521@nixpkgs.nixlore.dev>
In-Reply-To: <442540@nixpkgs.nixlore.dev>
References: <442540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442540#issuecomment-3418667521
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this PR relate in any way to the `pyproject-nix` framework by @adisbladis?

No, i think pyproject-nix focus on providing developing environment in one's pyproject.
This pr aim to provide mixed python-venv of python packages from both system and pypi.
