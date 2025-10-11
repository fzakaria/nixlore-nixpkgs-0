From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: joplin-desktop
Date: Sat, 11 Oct 2025 06:23:42 +0000
Message-ID: <450249.c3392972697@nixpkgs.nixlore.dev>
In-Reply-To: <450249@nixpkgs.nixlore.dev>
References: <450249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450249#issuecomment-3392972697
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possible fix is use clang_20 on darwin https://github.com/NixOS/nixpkgs/pull/449711/files https://github.com/NixOS/nixpkgs/pull/450202/files
