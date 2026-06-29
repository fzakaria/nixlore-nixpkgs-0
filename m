From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stylelint-lsp: remove pnpm_9's knownVulnerabilities, refactor
Date: Mon, 29 Jun 2026 23:00:46 +0000
Message-ID: <536260.c4838078537@nixpkgs.nixlore.dev>
In-Reply-To: <536260@nixpkgs.nixlore.dev>
References: <536260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536260#issuecomment-4838078537
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand if it's a blocker for removing the vulnerability warning.

It's not but we should check whether we need to set `stylelint-lsp.meta.knownVulnerabilities`.
