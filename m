From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accuweather: migrate accuweather to by name
Date: Tue, 02 Dec 2025 15:52:10 +0000
Message-ID: <467146.c3602732523@nixpkgs.nixlore.dev>
In-Reply-To: <467146@nixpkgs.nixlore.dev>
References: <467146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467146#issuecomment-3602732523
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is LLM brained nonsense.

Reusable libraries cannot be migrated to by-name and need to stay in python-modules to be available under all versioned python interpreter package sets.
