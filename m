From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gss: fix Darwin build by pinning autoconf269
Date: Mon, 20 Apr 2026 05:55:53 +0000
Message-ID: <511361.c4278212490@nixpkgs.nixlore.dev>
In-Reply-To: <511361@nixpkgs.nixlore.dev>
References: <511361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511361#issuecomment-4278212490
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I've seen this before for musl. Upstream needs to update their vendored gnulib code.
