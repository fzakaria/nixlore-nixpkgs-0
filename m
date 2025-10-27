From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: 0.25.1 -> 0.25.2, fix update script
Date: Mon, 27 Oct 2025 08:20:10 +0000
Message-ID: <456029.c3450014939@nixpkgs.nixlore.dev>
In-Reply-To: <456029@nixpkgs.nixlore.dev>
References: <456029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456029#issuecomment-3450014939
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a completely different note, i noticed that nix-update seems to update the Go Derivation hash but seems to use the generated hash for the Protobuf Derivation.
