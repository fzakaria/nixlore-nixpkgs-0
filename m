From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clevis: clevis-decrypt-tang fails during boot due to "curl: command not found"
Date: Tue, 24 Feb 2026 21:59:46 +0000
Message-ID: <490395.c3954966774@nixpkgs.nixlore.dev>
In-Reply-To: <490395@nixpkgs.nixlore.dev>
References: <490395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490395#issuecomment-3954966774
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that https://github.com/NixOS/nixpkgs/pull/491314 fixes the issue, and it's available in nixos-unstable now.
