From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: do not conditionalize on console.
Date: Thu, 26 Feb 2026 21:29:44 +0000
Message-ID: <480686.c3969340715@nixpkgs.nixlore.dev>
In-Reply-To: <480686@nixpkgs.nixlore.dev>
References: <480686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480686#issuecomment-3969340715
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should add a test that runs `machinectl login` on a nixos container as regression test
