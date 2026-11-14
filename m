From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport_18: fix build by pinning Go 1.26
Date: Sat, 14 Nov 2026 20:52:00 +0000
Message-ID: <585741.c6884027799@nixpkgs.nixlore.dev>
In-Reply-To: <585741@nixpkgs.nixlore.dev>
References: <585741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585741#issuecomment-6884027799
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is due to our patch https://github.com/NixOS/nixpkgs/blob/7e8db5ec21183cbeab90ccad24d10e118cc7dc62/pkgs/build-support/teleport/rdpclient.patch.

It fails with the same error without that patch.
