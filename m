From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fetchPypi: stop inheriting format from the main package
Date: Sun, 11 Jan 2026 13:45:59 +0000
Message-ID: <477595.c3734576145@nixpkgs.nixlore.dev>
In-Reply-To: <477595@nixpkgs.nixlore.dev>
References: <477595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477595#issuecomment-3734576145
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merge conflict was from me moving all my python packages to `finalAttrs`, where one had a `wheel` format which was inlined :eyes:
