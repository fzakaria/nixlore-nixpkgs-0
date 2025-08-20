From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nexusmods-app: 0.14.3 -> 0.15.2
Date: Wed, 20 Aug 2025 14:34:24 +0000
Message-ID: <433654.c3206683243@nixpkgs.nixlore.dev>
In-Reply-To: <433654@nixpkgs.nixlore.dev>
References: <433654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433654#issuecomment-3206683243
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'll poke around at the end of the day)

I was asked the other week about vendoring a subset of the data- that's fine. At runtime, the App will resolve games it doesn't know- the vendored info is purely for speeding up initial startup.
