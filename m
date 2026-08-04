From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntr: 2.0.0 -> 2.1.0
Date: Tue, 04 Aug 2026 07:17:15 +0000
Message-ID: <548453.c5175808018@nixpkgs.nixlore.dev>
In-Reply-To: <548453@nixpkgs.nixlore.dev>
References: <548453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548453#issuecomment-5175808018
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works, but the test failure seems odd. I'm debugging it locally, but `result` seems to evaluate to nothing? Did the behaviour of `exec` change?
