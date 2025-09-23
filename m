From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Tue, 23 Sep 2025 04:24:12 +0000
Message-ID: <444470.rc2371089442@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369356673@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369356673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2371089442
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/store-tls-pointer-in-win32-tls.patch b/pkgs/os-specific/cygwin/newlib-cygwin/store-tls-pointer-in-win32-tls.patch

That makes sense to me. You can add some sort of note with this in the code, with instructions to test then upstream.
