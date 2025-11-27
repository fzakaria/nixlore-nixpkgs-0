From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: micromamba
Date: Thu, 27 Nov 2025 09:07:55 +0000
Message-ID: <456288.c3584844923@nixpkgs.nixlore.dev>
In-Reply-To: <456288@nixpkgs.nixlore.dev>
References: <456288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456288#issuecomment-3584844923
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime you can just use mamba-cpp and alias it as micromamba. It's almost the same thing, micromamba is just a statically linked mamba-cpp at this point.
