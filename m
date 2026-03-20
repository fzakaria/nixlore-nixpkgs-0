From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-documentserver: 9.2.1 to 9.3.1
Date: Fri, 20 Mar 2026 08:47:38 +0000
Message-ID: <501328.c4096639775@nixpkgs.nixlore.dev>
In-Reply-To: <501328@nixpkgs.nixlore.dev>
References: <501328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501328#issuecomment-4096639775
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly opening a docx file with this updated version fails with a client-side `changesError: Error: TypeError: can't access property "replaceAll", e is undefined Script: https://onlyoffice.myorg/9.3.1-1kbdxxgsx3lnasmv943p46q0ff08bvw6/sdkjs/word/sdk-all.js Line: 12798:62"`
