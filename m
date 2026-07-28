From: "igorvolocRC" <igorvolocRC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode{,-desktop}: 1.18.4 -> 1.18.9
Date: Tue, 28 Jul 2026 21:54:07 +0000
Message-ID: <546440.c5110085971@nixpkgs.nixlore.dev>
In-Reply-To: <546440@nixpkgs.nixlore.dev>
References: <546440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546440#issuecomment-5110085971
X-GitHub-Login: igorvolocRC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @delafthi  
I did check OpenCode v1.18.9, but I can't currently test it reliably because my environment must use our company npm mirror. The mirror has not synchronized `gitlab-ai-provider@6.12.0`, which is required by v1.18.9, so dependency resolution fails.
