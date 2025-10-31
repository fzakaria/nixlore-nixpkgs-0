From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.5 -> 0.9.6
Date: Fri, 31 Oct 2025 11:40:21 +0000
Message-ID: <456974.c3472684050@nixpkgs.nixlore.dev>
In-Reply-To: <456974@nixpkgs.nixlore.dev>
References: <456974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456974#issuecomment-3472684050
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might make sense to decouple uv and uv-build, and send only the latter via staging.
