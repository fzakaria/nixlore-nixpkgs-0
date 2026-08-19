From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchsvn, fetchsvnssh: enable strictDeps, enable structuredAttrs
Date: Wed, 19 Aug 2026 19:40:57 +0000
Message-ID: <552753.r4976073164@nixpkgs.nixlore.dev>
In-Reply-To: <552753@nixpkgs.nixlore.dev>
References: <552753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552753#pullrequestreview-4976073164
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally nothing jumps out for me as wrong, but given this changes fixed-output derivations, it probably deserves some manual testing as a simple `nixpkgs-review` won't catch it
