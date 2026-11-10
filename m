From: "airRnot1106" <airRnot1106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jactionlint: 2.4.0 -> 2.5.0
Date: Tue, 10 Nov 2026 05:54:43 +0000
Message-ID: <585917.c6760205307@nixpkgs.nixlore.dev>
In-Reply-To: <585917@nixpkgs.nixlore.dev>
References: <585917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585917#issuecomment-6760205307
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking into this.

I think we should proceed with Option 1 and skip the date-sensitive fixtures for now. I would prefer to avoid builds breaking in April, especially considering that nixpkgs often runs well after release dates.

Best regards,
