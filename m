From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Thu, 18 Sep 2025 20:50:54 +0000
Message-ID: <440251.c3309689750@nixpkgs.nixlore.dev>
In-Reply-To: <440251@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#issuecomment-3309689750
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What test caught that shell script problem? That would be handy to run locally.

I checked out the branch locally and ran `nom-build -A nixosTests.tpm2`
