From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak: not reproducible
Date: Wed, 24 Sep 2025 22:58:10 +0000
Message-ID: <445902.c3330961885@nixpkgs.nixlore.dev>
In-Reply-To: <445902@nixpkgs.nixlore.dev>
References: <445902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445902#issuecomment-3330961885
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
--- wczbnyi3pccklzpxf2lzxa13gl8dg7lg-keycloak-26.3.4/META-INF/keycloak-persisted.properties	2025-09-24 13:07:12.000000000 +1000
+++ 00vv81byldkrgm6bv4k0lg07xsfay68x-keycloak-optimized-26.3.4/META-INF/keycloak-persisted.properties	2025-09-25 07:41:50.000000000 +1000
@@ -1,5 +1,5 @@
 # Auto-generated, DO NOT change this file
-#Wed Sep 24 03:07:10 UTC 2025
+#Wed Sep 24 21:41:48 UTC 2025
 kc.optimized=true
 kc.profile=prod
 kc.provider.file.p96gwmfyz64g77m5xf7x8kgw5yibg6fs-io_quarkiverse_systemd_notify_quarkus-systemd-notify-deployment-1.0.1.jar.last-modified=1000
```
