From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: setuid use of bubblewrap is not supported in this build
Date: Sat, 23 May 2026 02:00:46 +0000
Message-ID: <523200.c4523821591@nixpkgs.nixlore.dev>
In-Reply-To: <523200@nixpkgs.nixlore.dev>
References: <523200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523200#issuecomment-4523821591
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken by https://github.com/containers/bubblewrap/pull/742, I guess. I also tried to reproduce this in a minimal installation media and steam worked there, so for now I'm assuming I screwed up somewhere
