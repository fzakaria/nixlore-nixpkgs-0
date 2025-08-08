From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: build failure (regression) on aarch64-darwin
Date: Fri, 08 Aug 2025 13:19:11 +0000
Message-ID: <431464.c3167885486@nixpkgs.nixlore.dev>
In-Reply-To: <431464@nixpkgs.nixlore.dev>
References: <431464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431464#issuecomment-3167885486
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about applying [the patch offered to upstream](https://github.com/ollama/ollama/issues/11795#issuecomment-3165903544) to fix builds on darwin?
