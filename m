From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: disable failing tests on darwin
Date: Thu, 07 Aug 2025 21:13:35 +0000
Message-ID: <431810.c3165720164@nixpkgs.nixlore.dev>
In-Reply-To: <431810@nixpkgs.nixlore.dev>
References: <431810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431810#issuecomment-3165720164
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds with this change, but at runtime crashes whenever doing `ollama run`.
