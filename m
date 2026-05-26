From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.certbot: 5.4.0 -> 5.6.0
Date: Tue, 26 May 2026 16:09:48 +0000
Message-ID: <508197.c4546010188@nixpkgs.nixlore.dev>
In-Reply-To: <508197@nixpkgs.nixlore.dev>
References: <508197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508197#issuecomment-4546010188
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

certbot-nginx fails with
```
============================= test session starts ==============================
platform linux -- Python 3.13.13, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/source
configfile: pytest.ini
collected 0 items                                                              

============================ no tests ran in 0.01s =============================
```
Please make sure that certbot-full builds.
