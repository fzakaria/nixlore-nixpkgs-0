From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Hard-code log directory to /var/log/murmur
Date: Sun, 14 Sep 2025 08:48:36 +0000
Message-ID: <442806.c3289360203@nixpkgs.nixlore.dev>
In-Reply-To: <442806@nixpkgs.nixlore.dev>
References: <442806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442806#issuecomment-3289360203
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally with and without `logToFile` enabled. In both cases the intended functionality worked.
