From: "thomastaylor312" <thomastaylor312@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-extensions.rust-lang.rust-analyzer
Date: Fri, 10 Oct 2025 05:08:00 +0000
Message-ID: <450149.c3388309380@nixpkgs.nixlore.dev>
In-Reply-To: <450149@nixpkgs.nixlore.dev>
References: <450149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450149#issuecomment-3388309380
X-GitHub-Login: thomastaylor312
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samestep I just ran into the same issue and I think this is related to #449891 which was fixed by #450202 which was an issue with clang compiling keytar
