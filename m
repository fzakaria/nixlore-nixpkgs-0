From: "EclStas" <EclStas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Fri, 14 Nov 2025 18:12:55 +0000
Message-ID: <454660.c3533968402@nixpkgs.nixlore.dev>
In-Reply-To: <454660@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#issuecomment-3533968402
X-GitHub-Login: EclStas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @eljamm , thank you for taking the time to review!
 
I'd like to see if `chipsec` will work with more platforms: it can be pretty useful even without the driver (e.g. to unpack uefi FV volumes). So I guess we have to wait for CI/`nixpkgs-review` to tell us if I have to restrict the platforms.
