From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak: add unix socket support
Date: Tue, 14 Jul 2026 21:55:56 +0000
Message-ID: <440968.c4974360489@nixpkgs.nixlore.dev>
In-Reply-To: <440968@nixpkgs.nixlore.dev>
References: <440968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440968#issuecomment-4974360489
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

superseded by https://github.com/NixOS/nixpkgs/pull/472219/ (the difference is that it requires users to manually add `junixsocket-common` and `junixsocket-native-common`, but changing that can be a future PR if it's wanted)
