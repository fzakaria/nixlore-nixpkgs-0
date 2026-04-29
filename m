From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Wed, 29 Apr 2026 23:48:10 +0000
Message-ID: <514568.c4348309174@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#issuecomment-4348309174
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda I've decided to split the treewide into multiple pr because trying to come up with one script that works reliable is way too difficult :sweat_smile: 

First chunk is adding/removing the leaf `/` according to the preference of the changelog source.

This will also allow me to handle @catuhana better
