From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {mumble, murmur}: fix build with Protobuf 34
Date: Mon, 23 Mar 2026 19:30:56 +0000
Message-ID: <501698.r3994153768@nixpkgs.nixlore.dev>
In-Reply-To: <501698@nixpkgs.nixlore.dev>
References: <501698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501698#pullrequestreview-3994153768
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry, I forgot to comment here. I'm good with the changes, but just keep in mind that neither pinning a package nor disabling the warnings are proper fixes. They are workarounds, which should be reflected in the commit message. Just keep that in mind in the future.

Reviewed-by: felixsinger <felixsinger@users.noreply.github.com>
