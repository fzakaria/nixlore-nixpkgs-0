From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-comgr: fix failure to find code object when xnack any variant should match
Date: Mon, 09 Mar 2026 16:59:46 +0000
Message-ID: <497809.c4025284111@nixpkgs.nixlore.dev>
In-Reply-To: <497809@nixpkgs.nixlore.dev>
References: <497809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497809#issuecomment-4025284111
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix! Apologies, a bit overwhelmed recently. On a cursory glance this looks fine, but I'm a bit concerned on whether this patch will have unintended effects on other architectures. I'll examine it closer this weekend and potentially draft up a more robust fix.
