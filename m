From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20251101_a -> 20260501_a
Date: Wed, 10 Dec 2025 09:20:26 +0000
Message-ID: <468562.c3636120827@nixpkgs.nixlore.dev>
In-Reply-To: <468562@nixpkgs.nixlore.dev>
References: <468562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468562#issuecomment-3636120827
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this update breaks Python support:

> SIC> py
> E-PYTHON,  SIC not compiled with Python binding

@bardeau : Is this related to changes upstream?
