From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clr-loader: 0.2.7 -> 0.2.10 + it and pythonnet to use .NET SDK 10
Date: Mon, 16 Feb 2026 04:34:58 +0000
Message-ID: <486605.c3906382521@nixpkgs.nixlore.dev>
In-Reply-To: <486605@nixpkgs.nixlore.dev>
References: <486605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486605#issuecomment-3906382521
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably be two commits, with the clr-loader one using the standard version-update format.

Also I think it'll need to be revised to remove the broken flag?

Otherwise it looks okay to me.

@JamieMagee I'm not sure how to reconcile this with #490215.
