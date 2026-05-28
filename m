From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: clean up Darwin patches
Date: Thu, 28 May 2026 00:55:14 +0000
Message-ID: <519065.c4559926540@nixpkgs.nixlore.dev>
In-Reply-To: <519065@nixpkgs.nixlore.dev>
References: <519065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519065#issuecomment-4559926540
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note, @zinzilulo managed to fix gcc13 compilation on darwin with the darwin gnat fixes we were working on in #522847, if that helps.
