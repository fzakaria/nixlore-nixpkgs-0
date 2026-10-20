From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [do not merge] go_1_26 upgrade with rebuild avoidance
Date: Tue, 20 Oct 2026 18:00:15 +0000
Message-ID: <576487.c6297609344@nixpkgs.nixlore.dev>
In-Reply-To: <576487@nixpkgs.nixlore.dev>
References: <576487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576487#issuecomment-6297609344
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

avoidance of libcap rebuilds appears to be almost entirely redundant with cacert, so nvm
