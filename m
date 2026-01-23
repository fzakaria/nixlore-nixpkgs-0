From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stalwart: secret doesn't work with agenix
Date: Fri, 23 Jan 2026 08:09:59 +0000
Message-ID: <482937.c3788953447@nixpkgs.nixlore.dev>
In-Reply-To: <482937@nixpkgs.nixlore.dev>
References: <482937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482937#issuecomment-3788953447
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All looks good, the error message for template rendering that showed up before isn't there at least. Can you check if login is failing again. And perhaps also double check that your age encrypted file doesn't contain a newline at the end of the line
