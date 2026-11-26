From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 4.5.8 -> 5.1.0
Date: Thu, 26 Nov 2026 20:33:42 +0000
Message-ID: <586876.c7202827983@nixpkgs.nixlore.dev>
In-Reply-To: <586876@nixpkgs.nixlore.dev>
References: <586876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586876#issuecomment-7202827983
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ttyd somehow doesn't seem to be working properly anymore, but the libwebsockets test server itself seems to work fine. Since ttyd also seems quite undermaintained, I don't think that's the best test app to use. But it was very lightweight, that's why I liked testing with it.
