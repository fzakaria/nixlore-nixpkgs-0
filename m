From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: Try url list if flat hash does not match
Date: Sat, 21 Nov 2026 21:59:00 +0000
Message-ID: <583813.c7069855856@nixpkgs.nixlore.dev>
In-Reply-To: <583813@nixpkgs.nixlore.dev>
References: <583813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583813#issuecomment-7069855856
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to add that it would be nice if it also tried the hashed mirrors if no match is found. From what I can see this shouldn't be too difficult to implement
