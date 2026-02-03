From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8761b-firmware: rtk1395 -> 162105963
Date: Tue, 03 Feb 2026 09:48:15 +0000
Message-ID: <486340.c3840242020@nixpkgs.nixlore.dev>
In-Reply-To: <486340@nixpkgs.nixlore.dev>
References: <486340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486340#issuecomment-3840242020
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised that the old version of this package doesn't actually contain the 8761**bu**, only the 8761**b** firmware (that was being used from `linux-firmware` in my testing). It doesn't actually matter though.
