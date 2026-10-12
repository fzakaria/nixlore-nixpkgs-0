From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build sevenzipjbinding on aarch64-darwin
Date: Mon, 12 Oct 2026 22:53:49 +0000
Message-ID: <525313.c6134169410@nixpkgs.nixlore.dev>
In-Reply-To: <525313@nixpkgs.nixlore.dev>
References: <525313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525313#issuecomment-6134169410
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to land my tests and I think this is a genuine improvement for MacOS. Unfortunately I'm not on MacOS so I can't validate 
Also 7zip4j appears to be a giant mess
Maybe there is a need for an upstream dependency switch that simplifies this and makes removing Rosetta easy?
