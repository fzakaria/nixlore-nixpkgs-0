From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 2.0.13 -> 2.0.14
Date: Sat, 30 Aug 2025 07:25:00 +0000
Message-ID: <438235.r3170925207@nixpkgs.nixlore.dev>
In-Reply-To: <438235@nixpkgs.nixlore.dev>
References: <438235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438235#pullrequestreview-3170925207
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works okay for me.
I downgraded and upgraded multiple types of firmware, including UEFI and USB devices.

I found this issue: https://github.com/fwupd/fwupd/issues/9184
But I've also been running into it on Fedora, building from source, so I don't think it's nixpkgs related.

Let's also wait for @r-vdp's review

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
