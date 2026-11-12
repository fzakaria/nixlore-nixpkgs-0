From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linphonePackages.linphone-desktop: 6.2.0 -> 6.2.4, build against OpenSSL instead of mbedtls
Date: Thu, 12 Nov 2026 20:16:24 +0000
Message-ID: <587260.rc4555813811@nixpkgs.nixlore.dev>
In-Reply-To: <587260.patch.eafcedd07326@nixpkgs.nixlore.dev>
References: <587260@nixpkgs.nixlore.dev> <587260.patch.eafcedd07326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587260#discussion_r4555813811
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/record-in-wav-format.patch b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/record-in-wav-format.patch

I don't know what this patch does, but call recording doesn't work for me even with it. So should we just drop it? Or is it specific to my setup?
