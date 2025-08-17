From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wpsoffice
Date: Sun, 17 Aug 2025 11:42:05 +0000
Message-ID: <433016.c3194330069@nixpkgs.nixlore.dev>
In-Reply-To: <433016@nixpkgs.nixlore.dev>
References: <433016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433016#issuecomment-3194330069
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The content of the downloadeded "deb" file is an access denied page:
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error><Code>AccessDenied</Code><Message>Access Denied</Message><RequestId>9AEZA50ZNZBSPZXN</RequestId><HostId>F1tlP+Uirds8Ahvblx3WR5tPXHtwS7/9RKymfeEUb+rdxOyZzZisoSdhtBZJusaJv2o7Nmq5+Cs=</HostId></Error>
```
