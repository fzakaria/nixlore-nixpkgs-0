From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: deprecate
Date: Sun, 24 May 2026 22:30:58 +0000
Message-ID: <522229.c4530292996@nixpkgs.nixlore.dev>
In-Reply-To: <522229@nixpkgs.nixlore.dev>
References: <522229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522229#issuecomment-4530292996
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Antigravity CLI is a binary blob which doesn't work on some kernels and CPUs. There is a lot of complaints about this already.

Also, as already mentioned Gemini CLI is not deprecated, only _some_ tiers will be transitioned to Antigravity CLI:

> Open Source: You will continue to see us work on GitHub as we keep Gemini CLI updated with latest model releases, bugs and security fixes for our enterprise customers. The project remains available to the community as an Apache 2.0 licensed repository with no changes.
