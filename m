From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyway: 12.8.1 -> 12.10.0
Date: Fri, 13 Feb 2026 20:42:10 +0000
Message-ID: <489972.r3799426922@nixpkgs.nixlore.dev>
In-Reply-To: <489972@nixpkgs.nixlore.dev>
References: <489972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489972#pullrequestreview-3799426922
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
flyway --version returned a non-zero exit code.
Exception in thread "main" java.util.ServiceConfigurationError: org.flywaydb.core.extensibility.Plugin: org.flywaydb.database.nc.mongodb.MongoDBDatabase Unable to get public no-arg constructor
```
