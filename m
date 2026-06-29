From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: allow runtimeShellPackage to be referenced by curl.dev
Date: Mon, 29 Jun 2026 14:55:33 +0000
Message-ID: <536570.c4833923877@nixpkgs.nixlore.dev>
In-Reply-To: <536570@nixpkgs.nixlore.dev>
References: <536570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536570#issuecomment-4833923877
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that this fixes `pkgsCross.aarch64-multiplatform.curlMinimal.dev`. @Scrumplex would you like to give this a look?
