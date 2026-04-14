From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Tue, 14 Apr 2026 15:02:14 +0000
Message-ID: <464258.c4244942303@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-4244942303
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you elaborate or provide external documentation for the new
structured attributes requirement for new packages?

I can see from CI that its expecting `strictDeps` and structured
attributes, but with no references to documentation that explains *what*
the requirement precisely consists of, which leaves a lot in question.

On 14.04.2026 04:06, Ramses wrote:
>r-vdp left a comment (NixOS/nixpkgs#464258)
>
>CI is falling, we require structured attrs now for new packages.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-4243385118
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
