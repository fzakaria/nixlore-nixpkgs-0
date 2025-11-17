From: "aadnrs" <aadnrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-vmr: correct the broken platform entry
Date: Mon, 17 Nov 2025 04:43:03 +0000
Message-ID: <462215.c3539929655@nixpkgs.nixlore.dev>
In-Reply-To: <462215@nixpkgs.nixlore.dev>
References: <462215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462215#issuecomment-3539929655
X-GitHub-Login: aadnrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to only mark is as broken when host is `aarch64-darwin` and target is `x86_64-darwin`? I am on the latter, and natively it *should* build just fine.
