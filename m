From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-dkimsign: fix libexec path inconsistency
Date: Fri, 02 Jan 2026 11:15:46 +0000
Message-ID: <476203.c3705114868@nixpkgs.nixlore.dev>
In-Reply-To: <476203@nixpkgs.nixlore.dev>
References: <476203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476203#issuecomment-3705114868
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg test fails at `smtp2.wait_for_unit("dovecot2")` which I have no intention to fix.
