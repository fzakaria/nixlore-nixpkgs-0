From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitinerary: expose kitinerary-extractor binary from the package
Date: Sun, 27 Sep 2026 10:41:34 +0000
Message-ID: <567243.c5855120615@nixpkgs.nixlore.dev>
In-Reply-To: <567243@nixpkgs.nixlore.dev>
References: <567243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567243#issuecomment-5855120615
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an implementation detail and not public API, presumably? You can just run it from libexec.
