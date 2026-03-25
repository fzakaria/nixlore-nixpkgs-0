From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: versionCheckHook: cannot set empty `versionCheckProgramArg`
Date: Wed, 25 Mar 2026 05:52:30 +0000
Message-ID: <503136.c4123987049@nixpkgs.nixlore.dev>
In-Reply-To: <503136@nixpkgs.nixlore.dev>
References: <503136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503136#issuecomment-4123987049
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it can default to `[ meta.mainProgram "--version" ]`.
