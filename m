From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: use `mkPackageOption`
Date: Tue, 20 Oct 2026 02:01:06 +0000
Message-ID: <575497.c6281584543@nixpkgs.nixlore.dev>
In-Reply-To: <575497@nixpkgs.nixlore.dev>
References: <575497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575497#issuecomment-6281584543
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reviewing I noticed that the `tiddlywiki` package has no [maintainers](https://github.com/NixOS/nixpkgs/blob/6bbd6b17a053190e5812aa58dfad479dd80a3ac3/maintainers/README.md#definition-and-role-of-the-maintainer) since ae7a40af643339798de01f0d000b44c697820afc, which is unfortunate because changes such as updates require the attention of random people to get merged.

If you use this package consider becoming a maintainer (this is unrelated to this particular pull request and no requirement, just a heads up).
