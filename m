From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bind: use service type notify-reload, always restart
Date: Sat, 10 Oct 2026 22:48:44 +0000
Message-ID: <568072.c6103015395@nixpkgs.nixlore.dev>
In-Reply-To: <568072@nixpkgs.nixlore.dev>
References: <568072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568072#issuecomment-6103015395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this only reload the config or gracefully exec into the new binary with new dependencies?
