From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible-lint: build_failure: outdated dependency - ansible-compat>=25.8.0 not satisfied by version 25.1.5
Date: Wed, 19 Nov 2025 08:09:15 +0000
Message-ID: <460422.c3551334650@nixpkgs.nixlore.dev>
In-Reply-To: <460422@nixpkgs.nixlore.dev>
References: <460422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460422#issuecomment-3551334650
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah until ansible-lint introduces new rules and we have to fix those in order to make our CI pass again which happened this year as well when a minor release was merged.
