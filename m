From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clr-loader: 0.2.7 -> 0.2.10 + it and pythonnet to use .NET SDK 10
Date: Mon, 16 Feb 2026 15:36:17 +0000
Message-ID: <486605.c3909129145@nixpkgs.nixlore.dev>
In-Reply-To: <486605@nixpkgs.nixlore.dev>
References: <486605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486605#issuecomment-3909129145
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are still separate packages in nixpkgs with separate builds in hydra, so there's no reason to combine the commits IMO.  Having commits prefixed with package names is also something that's used by various tools/workflows.
