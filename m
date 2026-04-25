From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Sat, 25 Apr 2026 02:00:31 +0000
Message-ID: <495872.c4317490096@nixpkgs.nixlore.dev>
In-Reply-To: <495872@nixpkgs.nixlore.dev>
References: <495872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495872#issuecomment-4317490096
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With intel-llvm now merged, I rebased this onto the latest master, built it using `intel-llvm.stdenv` (and removed acpp), and the build works as expected 👍
