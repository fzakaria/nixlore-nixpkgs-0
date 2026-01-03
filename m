From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hydra
Date: Sat, 03 Jan 2026 11:50:43 +0000
Message-ID: <476278.c3707001486@nixpkgs.nixlore.dev>
In-Reply-To: <476278@nixpkgs.nixlore.dev>
References: <476278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476278#issuecomment-3707001486
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, https://github.com/NixOS/nixpkgs/pull/448061 is already merged 2 weeks ago to master, so the fix that was made between 7.10.1 and 7.10.2 in the ticket should be on our master. But could still be some regression either in gcc15 or libpqxx.

Cc @gepbird
