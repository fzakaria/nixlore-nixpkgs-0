From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/checkout: parallelize checkout of multiple commits on tmpfs
Date: Fri, 22 Aug 2025 16:55:57 +0000
Message-ID: <435526.c3215012014@nixpkgs.nixlore.dev>
In-Reply-To: <435526@nixpkgs.nixlore.dev>
References: <435526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435526#issuecomment-3215012014
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a selection of things people have done in GitHub actions to unload various daemons on macOS:

- https://github.com/search?q=%22launchctl+unload%22+path%3A.github&type=code&ref=advsearch
