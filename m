From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.9.0 -> 25.11.0
Date: Thu, 13 Nov 2025 18:31:02 +0000
Message-ID: <448102.c3529148953@nixpkgs.nixlore.dev>
In-Reply-To: <448102@nixpkgs.nixlore.dev>
References: <448102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448102#issuecomment-3529148953
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, but then we need to keep `broken = stdenv.hostPlatform.isDarwin;`
