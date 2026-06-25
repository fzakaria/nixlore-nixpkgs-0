From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald-{gateway,remote}: remove TLS support
Date: Thu, 25 Jun 2026 16:12:45 +0000
Message-ID: <535263.c4801689764@nixpkgs.nixlore.dev>
In-Reply-To: <535263@nixpkgs.nixlore.dev>
References: <535263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535263#issuecomment-4801689764
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's start with disabling TLS support, and getting the tests fixed. Just verified they now do succeed.
