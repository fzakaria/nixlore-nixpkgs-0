From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.1.4_=E2=86=92_1.1.5;_multi-output_d?= =?utf-8?q?erivation?=
Date: Sat, 21 Mar 2026 15:28:05 +0000
Message-ID: <501660.c4103565581@nixpkgs.nixlore.dev>
In-Reply-To: <501660@nixpkgs.nixlore.dev>
References: <501660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501660#issuecomment-4103565581
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vgbl … no, the manpages didn’t work at all. Can you review the *2nd* commit here. Is this what we meant to do when making a [multiple-output package](https://nixos.org/manual/nixpkgs/stable/#chap-multiple-output)?

I find the wording around `meta.outputsToInstall` unclear.
