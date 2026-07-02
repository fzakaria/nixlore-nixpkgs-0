From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: session-desktop
Date: Thu, 02 Jul 2026 10:54:58 +0000
Message-ID: <537728.c4864927046@nixpkgs.nixlore.dev>
In-Reply-To: <537728@nixpkgs.nixlore.dev>
References: <537728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537728#issuecomment-4864927046
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to wait for the upstream to update their pnpm version and use it to generate a new lock file. Before that, we can vendor our own lock file.
