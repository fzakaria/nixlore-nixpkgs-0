From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: make availability warnings into errors
Date: Mon, 29 Sep 2025 00:40:47 +0000
Message-ID: <445119.c3344478124@nixpkgs.nixlore.dev>
In-Reply-To: <445119@nixpkgs.nixlore.dev>
References: <445119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445119#issuecomment-3344478124
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to add the flag in `add-clang-cc-cflags-before.sh`, which avoids the issue with GCC compatibility.
