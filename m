From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl: 3.0.19 -> 3.0.20, 3.5.5 -> 3.5.6, 3.6.1 -> 3.6.2
Date: Thu, 09 Apr 2026 17:11:22 +0000
Message-ID: <507974.c4216088314@nixpkgs.nixlore.dev>
In-Reply-To: <507974@nixpkgs.nixlore.dev>
References: <507974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507974#issuecomment-4216088314
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.6.2 doesn't build for me any more, it fails to apply a patch `pkgs/development/libraries/openssl/3.5/openssl-aes-gcm-ppc-remove-localentry-directive.patch`, maybe it has already been applied upstream?
