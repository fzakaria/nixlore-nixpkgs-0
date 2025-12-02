From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add frontend build support to fix missing app/dist (fixes darwin)
Date: Tue, 02 Dec 2025 17:33:34 +0000
Message-ID: <463322.c3603211629@nixpkgs.nixlore.dev>
In-Reply-To: <463322@nixpkgs.nixlore.dev>
References: <463322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463322#issuecomment-3603211629
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben you didn't see the Metal failure mentioned in https://github.com/NixOS/nixpkgs/pull/467197 ?

If yes, I think that PR should be merged into this one (without the `rm -r app` part).
