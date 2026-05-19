From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-lsp: init at 262.4739.0
Date: Tue, 19 May 2026 11:53:59 +0000
Message-ID: <514623.c4487455513@nixpkgs.nixlore.dev>
In-Reply-To: <514623@nixpkgs.nixlore.dev>
References: <514623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514623#issuecomment-4487455513
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you can see that by inspecting older releases, e.g. https://github.com/Kotlin/kotlin-lsp/releases/tag/kotlin-lsp%2Fv0.253.10629. As long as they keep removing old releases I vote against putting this into nixpkgs, because it's effectively not reproducible.
