From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: keep enough to rebuild images from `vmlinux`
Date: Thu, 08 Oct 2026 13:31:17 +0000
Message-ID: <571170.r5457369683@nixpkgs.nixlore.dev>
In-Reply-To: <571170@nixpkgs.nixlore.dev>
References: <571170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571170#pullrequestreview-5457369683
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't currently have the capacity to check this detail for myself but does this increase the outPath size which users substitute? If so, a separate output may make sense.
