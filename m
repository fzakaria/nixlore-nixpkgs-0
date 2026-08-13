From: "nierob" <nierob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intune-portal: Unable to initialize GTK+
Date: Thu, 13 Aug 2026 08:03:36 +0000
Message-ID: <447473.c5277686400@nixpkgs.nixlore.dev>
In-Reply-To: <447473@nixpkgs.nixlore.dev>
References: <447473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447473#issuecomment-5277686400
X-GitHub-Login: nierob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Intune needs xwayland support. It works using https://github.com/Supreeeme/xwayland-satellite just fine for me.

I confirm, running it under xwayland-satellite, is a workable solution / workaround until intune works with pure wayland.
