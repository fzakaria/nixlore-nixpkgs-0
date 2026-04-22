From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheKafka_4_1: 4.1.1 -> 4.1.2
Date: Wed, 22 Apr 2026 11:04:19 +0000
Message-ID: <512332.c4295650594@nixpkgs.nixlore.dev>
In-Reply-To: <512332@nixpkgs.nixlore.dev>
References: <512332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512332#issuecomment-4295650594
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did run from result:
``` 
$ /nix/store/hra0qwnik8mmbx1d6v3h60j433zjj34d-apache-kafka-2.13-4.1.2/bin/kafka-jmx.sh --help
Dump JMX values to standard output.
Option                                   Description                           
------                                   -----------                           
--attributes <String: name>              The list of attributes to include in  
                                           the query. This is a comma-separated
                                           list. If no attributes are specified
                                           all objects will be queried.        
...
```
