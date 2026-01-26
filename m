From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assetripper: opening files not possible
Date: Mon, 26 Jan 2026 21:59:03 +0000
Message-ID: <484171.c3801955268@nixpkgs.nixlore.dev>
In-Reply-To: <484171@nixpkgs.nixlore.dev>
References: <484171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484171#issuecomment-3801955268
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ToasterUwU Forgot to ping you as well

I don't know if 1.3.0 worked, but if it did I would suggest we rollback the backport? Backports [should not contain any breaking changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
