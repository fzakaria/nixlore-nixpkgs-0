From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Sun, 01 Feb 2026 23:20:50 +0000
Message-ID: <486070.c3832256683@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#issuecomment-3832256683
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbisi I haven't used a jupyter notebook in a long time, especially not on nixpkgs - is there some kind of existing example you could refer me to, so that I can test that?

Also, do you think that would that require packaging [trame-jupyter-extension](https://github.com/Kitware/trame-jupyter-extension) as well? If so, I'd be worried about scope-creep; my goal wasn't to make each dependency work for everything, but to get a modern cadquery/cq-editor version back in nixpkgs.
