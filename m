From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender 5.1.0: segfault on startup due to LLVM version mismatch (LLVM 19 via OSL + LLVM 21)
Date: Tue, 28 Apr 2026 02:11:43 +0000
Message-ID: <508671.c4331858932@nixpkgs.nixlore.dev>
In-Reply-To: <508671@nixpkgs.nixlore.dev>
References: <508671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508671#issuecomment-4331858932
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by https://github.com/NixOS/nixpkgs/pull/514285/, please test and review.
