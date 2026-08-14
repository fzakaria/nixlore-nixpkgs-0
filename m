From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: use generic installation script on loongarch64
Date: Fri, 14 Aug 2026 13:30:55 +0000
Message-ID: <426834.c5293872280@nixpkgs.nixlore.dev>
In-Reply-To: <426834@nixpkgs.nixlore.dev>
References: <426834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426834#issuecomment-5293872280
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we still need those kernels at all? We have 6.18 LTS now, maybe we can just mark the older ones broken on loongarch?
