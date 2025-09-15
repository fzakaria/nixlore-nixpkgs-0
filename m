From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Mon, 15 Sep 2025 21:44:02 +0000
Message-ID: <440251.c3294062634@nixpkgs.nixlore.dev>
In-Reply-To: <440251@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#issuecomment-3294062634
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the base branch, spruced up the documentation, and changed the method for triggering udev changes.

The bulk of the new documentation is in a new page in the NixOS manual that describes the basics of what TPM hardware does and how the software ecosystem for it is organized.
