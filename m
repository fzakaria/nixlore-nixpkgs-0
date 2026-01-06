From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.92.3 -> 1.92.4
Date: Tue, 06 Jan 2026 16:04:55 +0000
Message-ID: <476474.c3715282263@nixpkgs.nixlore.dev>
In-Reply-To: <476474@nixpkgs.nixlore.dev>
References: <476474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476474#issuecomment-3715282263
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's definitely a kernel issue, and likely a redux of the https://github.com/tailscale/tailscale/issues/16966 I filed in August 2025 (which has recently had a spate of reports that it's recurring, due to Ubuntu shipping that in 25.04)

I haven't tracked it down beyond that.
