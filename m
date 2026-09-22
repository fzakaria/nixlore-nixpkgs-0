From: "AkosSeres" <AkosSeres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: prefer IPv4 for Gradle on Darwin
Date: Tue, 22 Sep 2026 19:00:21 +0000
Message-ID: <565650.c5782262037@nixpkgs.nixlore.dev>
In-Reply-To: <565650@nixpkgs.nixlore.dev>
References: <565650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565650#issuecomment-5782262037
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps gate it so it only adds the flag on Darwin? (and add a comment about else the sandbox-less Darwin builds breaking)

I did both, thanks for the suggestion
