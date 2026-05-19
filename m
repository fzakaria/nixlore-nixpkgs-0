From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerion: init at 0.3.2
Date: Tue, 19 May 2026 08:41:42 +0000
Message-ID: <521267.c4485967394@nixpkgs.nixlore.dev>
In-Reply-To: <521267@nixpkgs.nixlore.dev>
References: <521267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521267#issuecomment-4485967394
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to set the sourceProvenance for the binary. I thought it can be splitted into its own package since it's optional.
