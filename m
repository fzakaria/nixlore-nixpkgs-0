From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace CoreUtils in Stdenv with Uutils-CoreUtils in stdenv and other tools
Date: Sun, 07 Sep 2025 07:21:06 +0000
Message-ID: <440833.c3263553443@nixpkgs.nixlore.dev>
In-Reply-To: <440833@nixpkgs.nixlore.dev>
References: <440833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440833#issuecomment-3263553443
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the stdenv would ever move away from GNU coreutils. The stdenv is very GNU focused, if someone wishes to have an alternative stdenv with uutils-coreutils then that's fine. However, I don't think we'd ever change all of nixpkgs.
