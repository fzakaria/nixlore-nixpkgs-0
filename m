From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 7.1.10 -> 7.2.3
Date: Sat, 05 Sep 2026 17:58:14 +0000
Message-ID: <560274.c5553715597@nixpkgs.nixlore.dev>
In-Reply-To: <560274@nixpkgs.nixlore.dev>
References: <560274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560274#issuecomment-5553715597
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: it looks like linux_zen has stopped getting picked up by nixpkgs-update. It still has passthru.updateScript, and previous updates were automated, but both the 7.1.10 bump and this one were manual. Is that expected, or is something in the update automation no longer working?

cc @thiagokokada @jerrysm64 @AxerTheAxe
