From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver-bin: 25.3.0 -> 25.3.1
Date: Mon, 22 Dec 2025 11:21:38 +0000
Message-ID: <473225.c3681644959@nixpkgs.nixlore.dev>
In-Reply-To: <473225@nixpkgs.nixlore.dev>
References: <473225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473225#issuecomment-3681644959
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream stopped distributing the no-jdk version on linux, this PR switches to the "full" version and removes the jre.
A quick testing would be welcome on darwin :)
