From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: split xdg files into their own outputs
Date: Thu, 13 Nov 2025 20:24:51 +0000
Message-ID: <461350.c3529580523@nixpkgs.nixlore.dev>
In-Reply-To: <461350@nixpkgs.nixlore.dev>
References: <461350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461350#issuecomment-3529580523
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I just install `ghostty` do I get the service files installed? If not, we need to change this PR so that they are, but allow people to opt out of the service file install.
