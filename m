From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config: ruby-vips 2.3.0 support
Date: Mon, 05 Jan 2026 19:54:51 +0000
Message-ID: <472158.c3711885484@nixpkgs.nixlore.dev>
In-Reply-To: <472158@nixpkgs.nixlore.dev>
References: <472158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472158#issuecomment-3711885484
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if this fix is compatible with 2.2.5 we can backport, but otherwise users can override `gemConfig` like in your example
