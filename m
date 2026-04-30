From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python2Packages.buildPytonPackage: restructure with lib.extendMkDerivation
Date: Thu, 30 Apr 2026 03:33:31 +0000
Message-ID: <481423.c4349505372@nixpkgs.nixlore.dev>
In-Reply-To: <481423@nixpkgs.nixlore.dev>
References: <481423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481423#issuecomment-4349505372
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The goal here is to unblock backporting fixpoint-args support to 25.11

Why do we need that for Python 2? Nobody should be using that anymore.
