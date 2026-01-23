From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stalwart: secret doesn't work with agenix
Date: Fri, 23 Jan 2026 07:22:56 +0000
Message-ID: <482937.c3788739610@nixpkgs.nixlore.dev>
In-Reply-To: <482937@nixpkgs.nixlore.dev>
References: <482937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482937#issuecomment-3788739610
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `/run/credentials/stalwart-mail.service/` exist with your credential?

Also could you share the full log lines, these are cut by the $PAGER and lack the end of the line of `= "Macro expansion error for setting "authentication.fallback-admin.secret": Failed to >`
