From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zookeeper: replace outdated log4j with logback.xml
Date: Fri, 22 Aug 2025 06:33:38 +0000
Message-ID: <434309.c3213211649@nixpkgs.nixlore.dev>
In-Reply-To: <434309@nixpkgs.nixlore.dev>
References: <434309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434309#issuecomment-3213211649
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse, seems to me its working, its just that its not possible to control the log levels because it doesnt read the log4j.properties file
