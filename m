From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs/npm: nodejs's util.h shadows util.h from the macOS sdk (breaks node-pty)
Date: Fri, 31 Oct 2025 15:54:04 +0000
Message-ID: <457238.c3473732861@nixpkgs.nixlore.dev>
In-Reply-To: <457238@nixpkgs.nixlore.dev>
References: <457238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457238#issuecomment-3473732861
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIR both gemini-cli and qwen-code packages in nixpkgs have patches removing node-pty dependency
