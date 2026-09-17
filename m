From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.21 -> 1.2.31
Date: Thu, 17 Sep 2026 20:30:56 +0000
Message-ID: <560021.c5720818043@nixpkgs.nixlore.dev>
In-Reply-To: <560021@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021#issuecomment-5720818043
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I think only if you use one of the auth'd integrations and don't use your own developer account (like spotify)?

Like @nyakase said I think you can just put your own in the app now so I guess the apicredentials.h is for a better out-of-the-box experience?

I'm happy to alter this implementation if anyone has any strong feelings. I don't use any of those integrations I just use my own subsonic server and local files so I'm not the best person to ask about how best to utilize those features.
