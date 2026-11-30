From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: switch to kernel-bound systemd by default
Date: Mon, 30 Nov 2026 02:47:05 +0000
Message-ID: <569868.c7267313115@nixpkgs.nixlore.dev>
In-Reply-To: <569868@nixpkgs.nixlore.dev>
References: <569868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569868#issuecomment-7267313115
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius Are you planning to continue working on this or do you want someone else to pick it up? 

I rebased it and adjusted it for >= 6.12 kernels in https://github.com/NixOS/nixpkgs/commit/7e4dc04538b7e05f31400a354f108e3413912e80, I think that's all it needs, you can cherry pick that if you want.
