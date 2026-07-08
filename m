From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.29.0 -> 3.32.0
Date: Wed, 08 Jul 2026 11:07:00 +0000
Message-ID: <539557.r4653521406@nixpkgs.nixlore.dev>
In-Reply-To: <539557@nixpkgs.nixlore.dev>
References: <539557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539557#pullrequestreview-4653521406
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

What about updating the hashes in `kata-images.nix`?

Can you run a simple test of e.g. starting a Docker container with this runtime to make sure it works?
