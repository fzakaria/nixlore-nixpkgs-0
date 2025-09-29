From: "jkotran" <jkotran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "sssd: 2.9.7 -> 2.11.1"
Date: Mon, 29 Sep 2025 20:37:31 +0000
Message-ID: <446576.c3348963618@nixpkgs.nixlore.dev>
In-Reply-To: <446576@nixpkgs.nixlore.dev>
References: <446576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446576#issuecomment-3348963618
X-GitHub-Login: jkotran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be reconsidered? sssd 2.11.1 breaks Active Directory for previously joined machines and prevents joining new machines.
