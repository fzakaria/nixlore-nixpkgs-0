From: "Half-Shot" <Half-Shot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{desktop,web-unwrapped}: 1.12.30 -> 1.12.33, use electron 44
Date: Mon, 26 Oct 2026 07:36:05 +0000
Message-ID: <576521.c6410720752@nixpkgs.nixlore.dev>
In-Reply-To: <576521@nixpkgs.nixlore.dev>
References: <576521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576521#issuecomment-6410720752
X-GitHub-Login: Half-Shot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, with my Element hat on: Use approach 2 for now. There will be an npm package in the future but not immediately so you should seek to build `@element-hq/element-call-component` separately.
