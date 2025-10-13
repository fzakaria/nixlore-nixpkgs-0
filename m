From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Mon, 13 Oct 2025 11:26:56 +0000
Message-ID: <450675.c3397115692@nixpkgs.nixlore.dev>
In-Reply-To: <450675@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#issuecomment-3397115692
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for neglecting this; I'm only in the OVMF maintainance list to prevent the x86_64 version from breaking so I can ensure one of its dependents, Xen, keeps working. I have no idea how to maintain the Aarch64 versions of OVMF and EDK II, and I only have a passing knowledge of Cloud Hypervisor.
> 
> Anyways, the diff looks sensible, but I can't test it.

Thank you for the review! 
Is there anyone else we can ask about the changes for `aarch64`, we can ask for review? 
Since we use cloud hypervisor on `aarch64` and `x86_64` at the company, we can ask @blitz for a review for checking the cloud hypervisor changes.
