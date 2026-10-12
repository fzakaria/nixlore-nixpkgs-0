From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: preserve executability for unpacked files in asar (Resolves #573021)
Date: Mon, 12 Oct 2026 01:38:58 +0000
Message-ID: <573022.c6116225188@nixpkgs.nixlore.dev>
In-Reply-To: <573022@nixpkgs.nixlore.dev>
References: <573022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573022#issuecomment-6116225188
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux (vscode 1.140.0): `copilot-runtime` and the SDK's bundled `rg` are now 555, and Copilot agent mode works again.
