From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jackett
Date: Thu, 19 Mar 2026 17:37:12 +0000
Message-ID: <478145.c4092026080@nixpkgs.nixlore.dev>
In-Reply-To: <478145@nixpkgs.nixlore.dev>
References: <478145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478145#issuecomment-4092026080
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed by https://github.com/NixOS/nixpkgs/commit/da5389a9444517f14a77b02984678df6ba55e1c1

I am closing this, I understand the context about the possible patch that can be added to the jackett derivation to disable these tests,  but it can be done when it breaks again next year.
