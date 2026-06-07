From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dufs: fix build by adding cacert to preCheck
Date: Sun, 07 Jun 2026 10:18:08 +0000
Message-ID: <526701.c4642194294@nixpkgs.nixlore.dev>
In-Reply-To: <526701@nixpkgs.nixlore.dev>
References: <526701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526701#issuecomment-4642194294
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested build on x86_64-linux, looks good! Darwin did not fail on hydra probably because it was unsandboxed.
