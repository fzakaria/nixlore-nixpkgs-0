From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{18,19,20,21,22}.llvm: fix broken tests
Date: Sun, 11 Oct 2026 19:00:41 +0000
Message-ID: <572768.c6112554366@nixpkgs.nixlore.dev>
In-Reply-To: <572768@nixpkgs.nixlore.dev>
References: <572768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572768#issuecomment-6112554366
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve successfully built: the Darwin stdenv; LLVM 18–22 on Darwin; and LLVM 19, 20, and 22 on Linux. LLVM 18 and 21 on Linux are still building. I’ve also built both of Swift’s LLVM forks (17.0.0 and 21.0.0) successfully.
