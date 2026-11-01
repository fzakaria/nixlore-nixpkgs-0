From: "ItsLiyua" <ItsLiyua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.uvloop
Date: Sun, 01 Nov 2026 22:14:22 +0000
Message-ID: <572977.c6564665420@nixpkgs.nixlore.dev>
In-Reply-To: <572977@nixpkgs.nixlore.dev>
References: <572977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572977#issuecomment-6564665420
X-GitHub-Login: ItsLiyua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me uvloop also fails to build but in my case `tests/test_regr1.py::TestIssue39Regr::test_issue39_regression` fails. I have uvloop installed as a dependency of radicale if that matters.
