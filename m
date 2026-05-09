From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: add option to prebuild and bundle parsers
Date: Sat, 09 May 2026 09:51:28 +0000
Message-ID: <518336.c4412214082@nixpkgs.nixlore.dev>
In-Reply-To: <518336@nixpkgs.nixlore.dev>
References: <518336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518336#issuecomment-4412214082
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hilariously, since we "add a new package" and I have to adjust the old package to use __structuredAttrs and so forth, we have to target staging since https://github.com/NixOS/nixpkgs/pull/510526 hasn't made it to master.
