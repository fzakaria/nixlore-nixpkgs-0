From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-tools: stop the kernel module from referencing kernel.dev
Date: Tue, 10 Nov 2026 06:44:44 +0000
Message-ID: <574375.c6760960833@nixpkgs.nixlore.dev>
In-Reply-To: <574375@nixpkgs.nixlore.dev>
References: <574375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574375#issuecomment-6760960833
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would maybe remap the prefix to something like `/kernel` instead of nothing at all.
