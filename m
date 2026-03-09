From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mfcl8690cdwcupswrapper, mfcl8690cdwlpr
Date: Mon, 09 Mar 2026 20:54:48 +0000
Message-ID: <498351.c4026856351@nixpkgs.nixlore.dev>
In-Reply-To: <498351@nixpkgs.nixlore.dev>
References: <498351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498351#issuecomment-4026856351
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are for printer drivers. The vendors download page is here:
https://www.brother.de/support/mfcl8690cdw/downloads
The version for the drivers offered there is 1.5.0, the version that fails to build for me is 1.3.0, perhaps modifying the download link could suffice. Unfortunately I don't know how to test a modified package.
