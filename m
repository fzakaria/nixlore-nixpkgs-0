From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix riscv64-linux build
Date: Tue, 30 Jun 2026 11:05:44 +0000
Message-ID: <536619.c4842704362@nixpkgs.nixlore.dev>
In-Reply-To: <536619@nixpkgs.nixlore.dev>
References: <536619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536619#issuecomment-4842704362
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm not comfortable disabling tests _just_ because they fail. Those tests are there for a reason, and we should understand what the failure means or implies before disabling it.
