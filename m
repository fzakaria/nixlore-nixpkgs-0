From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypilot: patch CVE-2026-13482
Date: Wed, 01 Jul 2026 05:13:02 +0000
Message-ID: <537116.c4850459933@nixpkgs.nixlore.dev>
In-Reply-To: <537116@nixpkgs.nixlore.dev>
References: <537116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537116#issuecomment-4850459933
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried using `fetchpatch` instead of vendoring the patch?

Thanks @GaetanLepage ! 

Yeah I had tried earlier, it had failed. However I have add pushed the same again with `fetchpatch` to check if it would work.
