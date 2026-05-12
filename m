From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bazarr: add settings option
Date: Tue, 12 May 2026 17:10:21 +0000
Message-ID: <507378.c4432953846@nixpkgs.nixlore.dev>
In-Reply-To: <507378@nixpkgs.nixlore.dev>
References: <507378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507378#issuecomment-4432953846
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @connor-grady take a stab, feel free to close my PR or edit this one. I didn't see that in the docs so I didn't know that it's an option. What i did not find, is an easy way to do is create a language profile without using SQL.

https://github.com/rhoriguchi/nixos-setup/blob/f1f7b9e6807dc5e57ec61457790b881742df16f5/configuration/devices/headless/tier/arr/bazarr.nix#L80-L99
