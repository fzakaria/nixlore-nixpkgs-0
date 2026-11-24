From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XSParseKeyword: 0.48 -> 0.51
Date: Tue, 24 Nov 2026 02:42:37 +0000
Message-ID: <590390.c7120406155@nixpkgs.nixlore.dev>
In-Reply-To: <590390@nixpkgs.nixlore.dev>
References: <590390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590390#issuecomment-7120406155
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am an idiot. this diff doesn't actually do anything, because the `src` hardcodes the url. i tested the update manually correctly locally by applying the correct diff, but didn't verify the pr diff again >.>
