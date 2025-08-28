From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.mkDerivation: delay stdenv.cc checks
Date: Thu, 28 Aug 2025 18:40:06 +0000
Message-ID: <437867.c3234558832@nixpkgs.nixlore.dev>
In-Reply-To: <437867@nixpkgs.nixlore.dev>
References: <437867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437867#issuecomment-3234558832
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reasonable change. Making the recursion issues less fragile is always good.
