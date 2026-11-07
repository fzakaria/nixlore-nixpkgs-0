From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: 26.05 -> 26.11.1
Date: Sat, 07 Nov 2026 15:46:43 +0000
Message-ID: <583758.c6709271232@nixpkgs.nixlore.dev>
In-Reply-To: <583758@nixpkgs.nixlore.dev>
References: <583758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583758#issuecomment-6709271232
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador thanks for testing! I don't think the failing commands are included in the log snippets. The linux built succeeded for me. Do you think it might be an OOM failure?

I don't have a darwin machine to test or debug the issues there. If you could share the logs, I can make an attempt at fixing them, unless you have a patch on your end
