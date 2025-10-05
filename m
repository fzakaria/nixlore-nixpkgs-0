From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Sun, 05 Oct 2025 15:10:43 +0000
Message-ID: <444821.c3369121533@nixpkgs.nixlore.dev>
In-Reply-To: <444821@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#issuecomment-3369121533
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IANAL, but we're not distributing the software nor any derivative works right? The only thing we distribute is a "blueprint" text file of how you as the end user would go about making some changes if you were to download the software directly from the upstream distribution. It's up to the end user to actually realize those changes, and even then they are not breaking the license unless they go ahead and send someone their built binaries. As long as hydra does not build and distribute, I don't see any problem.
