From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl/mirrors: add mirrors for https://kernel.org/pub
Date: Mon, 06 Jul 2026 10:17:04 +0000
Message-ID: <538298.c4891639273@nixpkgs.nixlore.dev>
In-Reply-To: <538298@nixpkgs.nixlore.dev>
References: <538298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538298#issuecomment-4891639273
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bog.iitm.ac.in/kernel/linux/kernel/ has cert error as its x.509 SAN is `ftp.iitm.ac.in`, I would replace the domain with the latter one.
