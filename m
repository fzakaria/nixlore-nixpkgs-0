From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tailscale
Date: Thu, 01 Jan 2026 01:18:16 +0000
Message-ID: <474731.c3703136595@nixpkgs.nixlore.dev>
In-Reply-To: <474731@nixpkgs.nixlore.dev>
References: <474731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474731#issuecomment-3703136595
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine turning the test off. Tailscale is pretty important and gating it on a DNS fight test doesn't make sense to me. There's an update coming through staging-next. If it doesn't fix it, that's the next step.
