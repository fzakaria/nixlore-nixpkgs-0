From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] invoiceplane: 1.6.2 -> 1.6.3
Date: Mon, 25 Aug 2025 20:31:14 +0000
Message-ID: <431713.c3221649797@nixpkgs.nixlore.dev>
In-Reply-To: <431713@nixpkgs.nixlore.dev>
References: <431713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431713#issuecomment-3221649797
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into a composer validation error with 1.6.3

```
ERROR: composer files validation failed

The validation of the composer.json failed.
Make sure that the file composer.json is valid.

To address the issue efficiently, follow one of these steps:
  1. File an issue in the project's issue tracker with detailed information, and apply any available remote patches as a temporary solution (with  fetchpatch).
  2. If an immediate fix is needed or if reporting upstream isn't suitable, develop a temporary local patch.
```
