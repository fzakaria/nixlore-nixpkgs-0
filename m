From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: Skip umlaut test that fails on ZFS
Date: Thu, 18 Sep 2025 12:07:16 +0000
Message-ID: <427579.c3307097970@nixpkgs.nixlore.dev>
In-Reply-To: <427579@nixpkgs.nixlore.dev>
References: <427579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427579#issuecomment-3307097970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

APFS is by default ignoring casing of files which is also wrong and we still disable some tests because of it...
