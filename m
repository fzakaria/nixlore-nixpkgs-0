From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.openssh: use notify-reload for sshd
Date: Thu, 24 Jul 2025 15:56:10 +0000
Message-ID: <427620.r3052272495@nixpkgs.nixlore.dev>
In-Reply-To: <427620@nixpkgs.nixlore.dev>
References: <427620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427620#pullrequestreview-3052272495
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably also add this to `sshd@.service`, otherwise looks good to me :)
