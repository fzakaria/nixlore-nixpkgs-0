From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-bluetooth: 24.5.0 -> 26.6.1
Date: Tue, 14 Jul 2026 21:19:58 +0000
Message-ID: <532149.c4974099223@nixpkgs.nixlore.dev>
In-Reply-To: <532149@nixpkgs.nixlore.dev>
References: <532149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532149#issuecomment-4974099223
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked with my desktop's built-in bluetooth interface. Can initiate a pairing, but the agent doesn't seem to show the pin confirmation prompt anywhere, so I can't complete it. Also tested with Pantheon's bluetooth pairing, where a pin confirmation window does show up. Seems like this needs a closer look…
