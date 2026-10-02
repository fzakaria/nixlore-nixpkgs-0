From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build with debug assertions disabled
Date: Fri, 02 Oct 2026 08:23:05 +0000
Message-ID: <569325.c5948109481@nixpkgs.nixlore.dev>
In-Reply-To: <569325@nixpkgs.nixlore.dev>
References: <569325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569325#issuecomment-5948109481
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa upstream does some weird handling of it which means we end up with debug assertions enabled :(
