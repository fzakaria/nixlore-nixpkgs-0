From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbolyze: 3.1.9 -> 3.2.0
Date: Tue, 17 Mar 2026 23:35:34 +0000
Message-ID: <500277.c4078674397@nixpkgs.nixlore.dev>
In-Reply-To: <500277@nixpkgs.nixlore.dev>
References: <500277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500277#issuecomment-4078674397
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running the regression test (takes a while on my machine)

Yeah that one test for the deluxe length attributes was my fault, turns out beautifulsoup did not like extremely long polylines in svgs...
