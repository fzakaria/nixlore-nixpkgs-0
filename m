From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: never treat warnings as fatal
Date: Fri, 29 May 2026 16:55:04 +0000
Message-ID: <525603.c4577719342@nixpkgs.nixlore.dev>
In-Reply-To: <525603@nixpkgs.nixlore.dev>
References: <525603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525603#issuecomment-4577719342
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also ran into this when building firefox on staging. With this patch onnxruntime builds on x86_64-linux for me.
