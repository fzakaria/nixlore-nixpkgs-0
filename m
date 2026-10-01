From: "abus-sh" <abus-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-minimal-versions: init at 0.1.37
Date: Thu, 01 Oct 2026 12:35:37 +0000
Message-ID: <561567.c5931591591@nixpkgs.nixlore.dev>
In-Reply-To: <561567@nixpkgs.nixlore.dev>
References: <561567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561567#issuecomment-5931591591
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As is, it doesn't work for me. I changed it to `propagatedBuildInputs` locally, which fixes the issue.
