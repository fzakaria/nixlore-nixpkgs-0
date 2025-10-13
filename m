From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Mon, 13 Oct 2025 15:52:53 +0000
Message-ID: <450675.r3332166481@nixpkgs.nixlore.dev>
In-Reply-To: <450675@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#pullrequestreview-3332166481
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the OVMF changes seem reasonable and are just gating on CLOUDHV. Now whether they're correct for cloud-hypervisor, I can't say and will need sufficient testing. I'll defer that to the maintainers of cloud-hypervisor.
