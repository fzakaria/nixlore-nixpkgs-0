From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.59 -> 0.60
Date: Wed, 04 Feb 2026 14:41:21 +0000
Message-ID: <486798.c3847865046@nixpkgs.nixlore.dev>
In-Reply-To: <486798@nixpkgs.nixlore.dev>
References: <486798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486798#issuecomment-3847865046
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh, I should add a check to skip derivations that require kvm. My builder doesn't have kvm enabled.
