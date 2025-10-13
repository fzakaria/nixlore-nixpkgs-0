From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Mon, 13 Oct 2025 09:21:43 +0000
Message-ID: <450675.r3330618742@nixpkgs.nixlore.dev>
In-Reply-To: <450675@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#pullrequestreview-3330618742
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for neglecting this; I'm only in the OVMF maintainance list to prevent the x86_64 version from breaking so I can ensure one of its dependents, Xen, keeps working. I have no idea how to maintain the Aarch64 versions of OVMF and EDK II, and I only have a passing knowledge of Cloud Hypervisor.

Anyways, the diff looks sensible, but I can't test it.
