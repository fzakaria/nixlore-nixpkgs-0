From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Tue, 14 Oct 2025 08:31:48 +0000
Message-ID: <450675.r3334492953@nixpkgs.nixlore.dev>
In-Reply-To: <450675@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#pullrequestreview-3334492953
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The x86 version doesn't change. So there isn't any risk of breakage here. I've built `pkgsCross.aarch64-multiplatform.OVMF-cloud-hypervisor` without issues, but didn't test it.

Reviewed-by: blitz <blitz@users.noreply.github.com>
