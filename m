From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super: init at 0.1.0
Date: Thu, 12 Feb 2026 14:49:39 +0000
Message-ID: <476856.c3891398705@nixpkgs.nixlore.dev>
In-Reply-To: <476856@nixpkgs.nixlore.dev>
References: <476856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476856#issuecomment-3891398705
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests should also be a lot faster now, since they only use `runCommand` instead of a full VM.
