From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/84] maven: 3.9.16 -> 3.10.0
Date: Mon, 19 Oct 2026 17:08:33 +0000
Message-ID: <575970.c6272793859@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970#issuecomment-6272793859
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575970`
Commit: `09915e3b3087dcb84f354527300e037f14120d3b`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- intellij-idea-oss
- pycharm-oss

  ❌ 10 packages failed to build:

- graphhopper
- jnr-posix
- keycloakPlugins.keycloak-2fa-app-authenticator
- keycloakPlugins.keycloak-2fa-email-authenticator
- keycloakPlugins.keycloak-2fa-sms-authenticator
- keycloakPlugins.keycloak-enforce-mfa-authenticator
- polyglot
- tika
- tuxguitar
- vatprism

  ✅ 92 packages built:

- anyk
- authentik-outposts.ldap
- apgdiff
- cryptomator-cli
- authentik-outposts.proxy
- digital
- dependency-track
- exificient
- filius
- fop
- forge-mtg
- gephi
- bytecode-viewer
- global-platform-pro
- gol
- gpsbabel-gui
- h2
- hal-hardware-analyzer
- igraph_0
- ghidra-extensions.ghidra-delinker-extension
- authentik-outposts.radius
- certificate-ripper
- jchempaint
- jmc2obj
- jol
- joularjx
- jpmml-evaluator
- jsign
- jugglinglab
- cryptomator
- keycloak-config-cli
- checkstyle
- keycloakPlugins.keycloak-discord
- keycloakPlugins.keycloak-magic-link
- keycloakPlugins.keycloak-home-idp-discovery
- keycloakPlugins.keycloak-orgs
- keycloakPlugins.keycloak-restrict-client-auth
- keycloakPlugins.keycloak-remember-me-authenticator
- keycloakPlugins.keycloak-secrets-vault-provider
- kotlin-interactive-shell
- lemminx
- kotlin-language-server
- lizzieyzy
- mariadb-connector-java
- maven (maven3)
- megabasterd
- cfr
- mmj2
- mustang-cli
- mvnd
- ninjabrain-bot
- intellij-idea
- nzbhydra2
- open-pdf-sign
- openapi-generator-cli
- opendataloader-pdf
- jaxodraw
- openrefine
- asciidoc-full
- protege
- disorderfs
- s3proxy
- java-language-server
- schemaspy
- luksmeta
- secp256k1-jdk
- sonar-scanner-cli
- slipstream
- sonar-scanner-cli-minimal
- sonarlint-ls
- sqlline
- swagger-codegen3
- tabula-java
- tang
- quark-goldleaf
- trimmomatic
- verapdf
- verapdf-gui
- warpgate
- zxing
- asciidoc-full-with-plugins
- clevis
- tinymediamanager
- rep (kakounePlugins.rep)
- cratedb
- miktex
- commafeed
- scenebuilder
- sportstracker
- pdfsam-basic
- ns-usbloader
- authentik

---
### `aarch64-linux`

  ⏩ 2 packages marked as broken and skipped:

- intellij-idea-oss
- pycharm-oss

  ❌ 10 packages failed to build:

- graphhopper
- jnr-posix
- keycloakPlugins.keycloak-2fa-app-authenticator
- keycloakPlugins.keycloak-2fa-email-authenticator
- keycloakPlugins.keycloak-2fa-sms-authenticator
- keycloakPlugins.keycloak-enforce-mfa-authenticator
- polyglot
- tika
- tuxguitar
- vatprism

  ✅ 88 packages built:

- anyk
- authentik-outposts.radius
- bytecode-viewer
- checkstyle
- apgdiff
- cfr
- authentik-outposts.proxy
- certificate-ripper
- authentik-outposts.ldap
- cryptomator-cli
- digital
- exificient
- filius
- fop
- forge-mtg
- gephi
- global-platform-pro
- gol
- dependency-track
- h2
- gpsbabel-gui
- igraph_0
- hal-hardware-analyzer
- jchempaint
- jmc2obj
- jol
- joularjx
- jpmml-evaluator
- jugglinglab
- jsign
- keycloak-config-cli
- keycloakPlugins.keycloak-discord
- keycloakPlugins.keycloak-home-idp-discovery
- keycloakPlugins.keycloak-magic-link
- keycloakPlugins.keycloak-orgs
- ghidra-extensions.ghidra-delinker-extension
- keycloakPlugins.keycloak-remember-me-authenticator
- keycloakPlugins.keycloak-restrict-client-auth
- keycloakPlugins.keycloak-secrets-vault-provider
- kotlin-interactive-shell
- lemminx
- lizzieyzy
- kotlin-language-server
- mariadb-connector-java
- maven (maven3)
- megabasterd
- mmj2
- mustang-cli
- mvnd
- ninjabrain-bot
- jaxodraw
- nzbhydra2
- open-pdf-sign
- openapi-generator-cli
- opendataloader-pdf
- openrefine
- protege
- s3proxy
- asciidoc-full
- schemaspy
- secp256k1-jdk
- slipstream
- sonar-scanner-cli
- sonar-scanner-cli-minimal
- sonarlint-ls
- asciidoc-full-with-plugins
- sqlline
- swagger-codegen3
- tabula-java
- tang
- java-language-server
- trimmomatic
- miktex
- disorderfs
- verapdf
- verapdf-gui
- zxing
- warpgate
- intellij-idea
- sportstracker
- rep (kakounePlugins.rep)
- clevis
- tinymediamanager
- quark-goldleaf
- luksmeta
- ns-usbloader
- authentik
- scenebuilder

---
### `aarch64-darwin`

  ❌ 12 packages failed to build:

- digital
- graphhopper
- jnr-posix
- keycloakPlugins.keycloak-2fa-app-authenticator
- keycloakPlugins.keycloak-2fa-email-authenticator
- keycloakPlugins.keycloak-2fa-sms-authenticator
- keycloakPlugins.keycloak-enforce-mfa-authenticator
- secp256k1-jdk
- tika
- tuxguitar
- gephi
- ghidra-extensions.ghidra-delinker-extension

  ✅ 61 packages built:

- apgdiff
- checkstyle
- certificate-ripper
- cfr
- bytecode-viewer
- fop
- h2
- forge-mtg
- igraph_0
- java-language-server
- filius
- jchempaint
- jmc2obj
- jol
- jpmml-evaluator
- jugglinglab
- jaxodraw
- keycloak-config-cli
- keycloakPlugins.keycloak-discord
- keycloakPlugins.keycloak-home-idp-discovery
- keycloakPlugins.keycloak-magic-link
- keycloakPlugins.keycloak-orgs
- keycloakPlugins.keycloak-remember-me-authenticator
- keycloakPlugins.keycloak-restrict-client-auth
- keycloakPlugins.keycloak-secrets-vault-provider
- kotlin-interactive-shell
- exificient
- kotlin-language-server
- dependency-track
- lizzieyzy
- maven (maven3)
- megabasterd
- mariadb-connector-java
- mustang-cli
- ninjabrain-bot
- mvnd
- open-pdf-sign
- openapi-generator-cli
- protege
- hal-hardware-analyzer
- lemminx
- s3proxy
- schemaspy
- slipstream
- sonar-scanner-cli
- sonar-scanner-cli-minimal
- sonarlint-ls
- sqlline
- swagger-codegen3
- tabula-java
- trimmomatic
- verapdf
- verapdf-gui
- quark-goldleaf
- scenebuilder
- gol
- warpgate
- asciidoc-full-with-plugins
- asciidoc-full
- rep (kakounePlugins.rep)
- gpsbabel-gui

---

Error logs: `x86_64-linux`

graphhopper
<pre>    at org.apache.maven.graph.DefaultGraphBuilder.build (DefaultGraphBuilder.java:79)
    at org.apache.maven.DefaultMaven.buildGraph (DefaultMaven.java:459)
    at org.apache.maven.DefaultMaven.doExecute (DefaultMaven.java:203)
    at org.apache.maven.DefaultMaven.doExecute (DefaultMaven.java:179)
    at org.apache.maven.DefaultMaven.execute (DefaultMaven.java:105)
    at org.apache.maven.cli.MavenCli.execute (MavenCli.java:1017)
    at org.apache.maven.cli.MavenCli.doMain (MavenCli.java:299)
    at org.apache.maven.cli.MavenCli.main (MavenCli.java:219)
    at jdk.internal.reflect.DirectMethodHandleAccessor.invoke (DirectMethodHandleAccessor.java:103)
    at java.lang.reflect.Method.invoke (Method.java:580)
    at org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced (Launcher.java:255)
    at org.codehaus.plexus.classworlds.launcher.Launcher.launch (Launcher.java:201)
    at org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode (Launcher.java:362)
    at org.codehaus.plexus.classworlds.launcher.Launcher.main (Launcher.java:314)
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/InternalErrorException</pre>

jnr-posix
<pre>[INFO] ----------------------&lt; com.github.jnr:jnr-posix &gt;----------------------
[INFO] Building jnr-posix 3.1.18
[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[WARNING] The POM for org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 is missing, no dependency information available
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.291 s
[INFO] Finished at: 2026-10-19T15:43:15Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-2fa-app-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.002 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.008 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.204 s
[INFO] Finished at: 2026-10-19T16:06:42Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-2fa-email-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.002 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.007 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.181 s
[INFO] Finished at: 2026-10-19T16:06:42Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-2fa-sms-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.002 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.009 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.218 s
[INFO] Finished at: 2026-10-19T16:06:43Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-enforce-mfa-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.002 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.010 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.205 s
[INFO] Finished at: 2026-10-19T16:06:44Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

polyglot
<pre>[WARNING]
[INFO]
[INFO] -------------------&lt; org.DarisaDesigns:PolyGlotLinA &gt;-------------------
[INFO] Building PolyGlot Linear A 3.6.1
[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[WARNING] Plugin not found in any plugin repository: org.apache.maven.plugins:maven-assembly-plugin
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.094 s
[INFO] Finished at: 2026-10-19T16:06:45Z
[INFO] ------------------------------------------------------------------------
[ERROR] Error resolving version for plugin &#x27;org.apache.maven.plugins:maven-assembly-plugin&#x27; from the repositories [local (/build/source/.m2), central (https://repo.maven.apache.org/maven2)]: Plugin not found in any plugin repository -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginVersionResolutionException</pre>

tika
<pre>patching file tika-core/src/main/java/org/apache/tika/utils/XMLReaderUtils.java
Hunk #1 succeeded at 295 (offset -13 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
[INFO] Scanning for projects...
[ERROR] [ERROR] Some problems were encountered while processing the POMs:
[ERROR] &#x27;dependencyManagement.dependencies.dependency.(groupId:artifactId:type:classifier)&#x27; must be unique: org.apache.zookeeper:zookeeper:jar -&gt; duplicate declaration of version ${zookeeper.version} @ org.apache.tika:tika-parent:2.9.3, /build/source/tika-parent/pom.xml, line 880, column 19
 @
[ERROR] The build could not read 1 project -&gt; [Help 1]
[ERROR]
[ERROR]   The project org.apache.tika:tika:2.9.3 (/build/source/pom.xml) has 1 error
[ERROR]     &#x27;dependencyManagement.dependencies.dependency.(groupId:artifactId:type:classifier)&#x27; must be unique: org.apache.zookeeper:zookeeper:jar -&gt; duplicate declaration of version ${zookeeper.version} @ org.apache.tika:tika-parent:2.9.3, /build/source/tika-parent/pom.xml, line 880, column 19
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/ProjectBuildingException</pre>

tuxguitar
<pre>
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/mojo/maven-metadata.xml
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/plugins/maven-metadata.xml
[WARNING] Could not transfer metadata org.apache.maven.plugins/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[WARNING] Could not transfer metadata org.codehaus.mojo/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[WARNING] org.apache.maven.plugins/maven-metadata.xml failed to transfer from https://repo.maven.apache.org/maven2 during a previous attempt. This failure was cached in the local repository and resolution will not be reattempted until the update interval of central has elapsed or updates are forced. Original error: Could not transfer metadata org.apache.maven.plugins/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[WARNING] org.codehaus.mojo/maven-metadata.xml failed to transfer from https://repo.maven.apache.org/maven2 during a previous attempt. This failure was cached in the local repository and resolution will not be reattempted until the update interval of central has elapsed or updates are forced. Original error: Could not transfer metadata org.codehaus.mojo/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.297 s
[INFO] Finished at: 2026-10-19T16:15:56Z
[INFO] ------------------------------------------------------------------------
[ERROR] No plugin found for prefix &#x27;install&#x27; in the current project and in the plugin groups [org.apache.maven.plugins, org.codehaus.mojo] available from the repositories [local (/build/source/.m2), central (https://repo.maven.apache.org/maven2)] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/NoPluginFoundForPrefixException</pre>

vatprism
<pre>[INFO] ----------------------&lt; net.marvk.fs:vatsim-map &gt;-----------------------
[INFO] Building VATprism 0.3.6
[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[WARNING] The POM for org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 is missing, no dependency information available
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.156 s
[INFO] Finished at: 2026-10-19T16:19:14Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

---

Error logs: `aarch64-linux`

graphhopper
<pre>    at org.apache.maven.graph.DefaultGraphBuilder.build (DefaultGraphBuilder.java:79)
    at org.apache.maven.DefaultMaven.buildGraph (DefaultMaven.java:459)
    at org.apache.maven.DefaultMaven.doExecute (DefaultMaven.java:203)
    at org.apache.maven.DefaultMaven.doExecute (DefaultMaven.java:179)
    at org.apache.maven.DefaultMaven.execute (DefaultMaven.java:105)
    at org.apache.maven.cli.MavenCli.execute (MavenCli.java:1017)
    at org.apache.maven.cli.MavenCli.doMain (MavenCli.java:299)
    at org.apache.maven.cli.MavenCli.main (MavenCli.java:219)
    at jdk.internal.reflect.DirectMethodHandleAccessor.invoke (DirectMethodHandleAccessor.java:103)
    at java.lang.reflect.Method.invoke (Method.java:580)
    at org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced (Launcher.java:255)
    at org.codehaus.plexus.classworlds.launcher.Launcher.launch (Launcher.java:201)
    at org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode (Launcher.java:362)
    at org.codehaus.plexus.classworlds.launcher.Launcher.main (Launcher.java:314)
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/InternalErrorException</pre>

jnr-posix
<pre>[INFO] ----------------------&lt; com.github.jnr:jnr-posix &gt;----------------------
[INFO] Building jnr-posix 3.1.18
[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[WARNING] The POM for org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 is missing, no dependency information available
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.839 s
[INFO] Finished at: 2026-10-19T15:43:20Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-2fa-app-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.004 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.015 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.339 s
[INFO] Finished at: 2026-10-19T15:51:56Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-2fa-email-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.004 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.016 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.345 s
[INFO] Finished at: 2026-10-19T15:51:56Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-2fa-sms-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.003 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.014 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.320 s
[INFO] Finished at: 2026-10-19T15:51:57Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-enforce-mfa-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.003 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.013 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.312 s
[INFO] Finished at: 2026-10-19T15:51:57Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

polyglot
<pre>[WARNING]
[INFO]
[INFO] -------------------&lt; org.DarisaDesigns:PolyGlotLinA &gt;-------------------
[INFO] Building PolyGlot Linear A 3.6.1
[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[WARNING] Plugin not found in any plugin repository: org.apache.maven.plugins:maven-assembly-plugin
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.179 s
[INFO] Finished at: 2026-10-19T15:58:33Z
[INFO] ------------------------------------------------------------------------
[ERROR] Error resolving version for plugin &#x27;org.apache.maven.plugins:maven-assembly-plugin&#x27; from the repositories [local (/build/source/.m2), central (https://repo.maven.apache.org/maven2)]: Plugin not found in any plugin repository -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginVersionResolutionException</pre>

tika
<pre>patching file tika-core/src/main/java/org/apache/tika/utils/XMLReaderUtils.java
Hunk #1 succeeded at 295 (offset -13 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
[INFO] Scanning for projects...
[ERROR] [ERROR] Some problems were encountered while processing the POMs:
[ERROR] &#x27;dependencyManagement.dependencies.dependency.(groupId:artifactId:type:classifier)&#x27; must be unique: org.apache.zookeeper:zookeeper:jar -&gt; duplicate declaration of version ${zookeeper.version} @ org.apache.tika:tika-parent:2.9.3, /build/source/tika-parent/pom.xml, line 880, column 19
 @
[ERROR] The build could not read 1 project -&gt; [Help 1]
[ERROR]
[ERROR]   The project org.apache.tika:tika:2.9.3 (/build/source/pom.xml) has 1 error
[ERROR]     &#x27;dependencyManagement.dependencies.dependency.(groupId:artifactId:type:classifier)&#x27; must be unique: org.apache.zookeeper:zookeeper:jar -&gt; duplicate declaration of version ${zookeeper.version} @ org.apache.tika:tika-parent:2.9.3, /build/source/tika-parent/pom.xml, line 880, column 19
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/ProjectBuildingException</pre>

tuxguitar
<pre>
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/plugins/maven-metadata.xml
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/mojo/maven-metadata.xml
[WARNING] Could not transfer metadata org.apache.maven.plugins/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[WARNING] Could not transfer metadata org.codehaus.mojo/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[WARNING] org.apache.maven.plugins/maven-metadata.xml failed to transfer from https://repo.maven.apache.org/maven2 during a previous attempt. This failure was cached in the local repository and resolution will not be reattempted until the update interval of central has elapsed or updates are forced. Original error: Could not transfer metadata org.apache.maven.plugins/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[WARNING] org.codehaus.mojo/maven-metadata.xml failed to transfer from https://repo.maven.apache.org/maven2 during a previous attempt. This failure was cached in the local repository and resolution will not be reattempted until the update interval of central has elapsed or updates are forced. Original error: Could not transfer metadata org.codehaus.mojo/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  1.045 s
[INFO] Finished at: 2026-10-19T16:04:23Z
[INFO] ------------------------------------------------------------------------
[ERROR] No plugin found for prefix &#x27;install&#x27; in the current project and in the plugin groups [org.apache.maven.plugins, org.codehaus.mojo] available from the repositories [local (/build/source/.m2), central (https://repo.maven.apache.org/maven2)] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/NoPluginFoundForPrefixException</pre>

vatprism
<pre>[INFO] ----------------------&lt; net.marvk.fs:vatsim-map &gt;-----------------------
[INFO] Building VATprism 0.3.6
[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[WARNING] The POM for org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 is missing, no dependency information available
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.494 s
[INFO] Finished at: 2026-10-19T16:19:15Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

---

Error logs: `aarch64-darwin`

digital
<pre>        at java.base/java.security.AccessController.doPrivileged(AccessController.java:571)
        at java.base/sun.util.locale.provider.JRELocaleProviderAdapter.createSupportedLocaleString(JRELocaleProviderAdapter.java:466)
        at java.base/sun.util.locale.provider.JRELocaleProviderAdapter.createLanguageTagSet(JRELocaleProviderAdapter.java:453)
        at java.base/sun.util.locale.provider.JRELocaleProviderAdapter.getLanguageTagSet(JRELocaleProviderAdapter.java:443)
        at java.base/sun.util.resources.LocaleData$LocaleDataStrategy.getCandidateLocales(LocaleData.java:278)
        at java.base/sun.util.resources.Bundles.loadBundleOf(Bundles.java:144)
        at java.base/sun.util.resources.Bundles.of(Bundles.java:106)
        at java.base/sun.util.resources.LocaleData$1.run(LocaleData.java:185)
        at java.base/sun.util.resources.LocaleData$1.run(LocaleData.java:182)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:319)
        at java.base/sun.util.resources.LocaleData.getBundle(LocaleData.java:182)
        at java.base/sun.util.resources.LocaleData.getTimeZoneNames(LocaleData.java:113)
        at java.base/sun.util.locale.provider.LocaleResources.getTimeZoneNames(LocaleResources.java:323)
        at java.base/sun.util.cldr.CLDRTimeZoneNameProviderImpl.deriveFallbackName(CLDRTimeZoneNameProviderImpl.java:175)
        at java.base/sun.util.cldr.CLDRTimeZoneNameProviderImpl.deriveFallbackNames(CLDRTimeZoneNameProviderImpl.java:135)
        at java.base/sun.util.cldr.CLDRTimeZoneNameProviderImpl.getZoneStrings(CLDRTimeZoneNameProviderImpl.java:125)
        at java.base/sun.util.locale.provider.TimeZoneNameUtility.loadZoneStrings(TimeZoneNameUtility.java:86)
        at java.base/sun.util.locale.provider.TimeZoneNameUtility.getZoneStrings(TimeZoneNameUtility.java:72)
        at java.base/java.text.DateFormatSymbols.getZoneStringsImpl(DateFormatSymbols.java:852)
        at </pre>

graphhopper
<pre>    at org.apache.maven.graph.DefaultGraphBuilder.build (DefaultGraphBuilder.java:79)
    at org.apache.maven.DefaultMaven.buildGraph (DefaultMaven.java:459)
    at org.apache.maven.DefaultMaven.doExecute (DefaultMaven.java:203)
    at org.apache.maven.DefaultMaven.doExecute (DefaultMaven.java:179)
    at org.apache.maven.DefaultMaven.execute (DefaultMaven.java:105)
    at org.apache.maven.cli.MavenCli.execute (MavenCli.java:1017)
    at org.apache.maven.cli.MavenCli.doMain (MavenCli.java:299)
    at org.apache.maven.cli.MavenCli.main (MavenCli.java:219)
    at jdk.internal.reflect.DirectMethodHandleAccessor.invoke (DirectMethodHandleAccessor.java:103)
    at java.lang.reflect.Method.invoke (Method.java:580)
    at org.codehaus.plexus.classworlds.launcher.Launcher.launchEnhanced (Launcher.java:255)
    at org.codehaus.plexus.classworlds.launcher.Launcher.launch (Launcher.java:201)
    at org.codehaus.plexus.classworlds.launcher.Launcher.mainWithExitCode (Launcher.java:362)
    at org.codehaus.plexus.classworlds.launcher.Launcher.main (Launcher.java:314)
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/InternalErrorException</pre>

jnr-posix
<pre>[INFO] ----------------------&lt; com.github.jnr:jnr-posix &gt;----------------------
[INFO] Building jnr-posix 3.1.18
[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[WARNING] The POM for org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 is missing, no dependency information available
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.464 s
[INFO] Finished at: 2026-10-19T16:10:25Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-2fa-app-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.002 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.013 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.269 s
[INFO] Finished at: 2026-10-19T16:10:27Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-2fa-email-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.002 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.011 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.252 s
[INFO] Finished at: 2026-10-19T16:10:28Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-2fa-sms-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.002 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.009 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.227 s
[INFO] Finished at: 2026-10-19T16:10:30Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

keycloakPlugins.keycloak-enforce-mfa-authenticator
<pre>[INFO] app-authenticator .................................. SKIPPED
[INFO] enforce-mfa ........................................ SKIPPED
[INFO] mfa-dev-runner ..................................... SKIPPED
[INFO] keycloak-mfa-tools ................................. SUCCESS [  0.002 s]
[ERROR] sms-authenticator .................................. FAILURE [  0.009 s]
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.200 s
[INFO] Finished at: 2026-10-19T16:10:31Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.5.0 or one of its dependencies could not be resolved:
[ERROR]         Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.5.0 has not been downloaded from it before.
[ERROR] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException</pre>

secp256k1-jdk
<pre>[INFO] [daemon]         at java.base/sun.nio.ch.Net.bind0(Native Method)
[INFO] [daemon]         at java.base/sun.nio.ch.Net.bind(Net.java:522)
[INFO] [daemon]         at java.base/sun.nio.ch.Net.bind(Net.java:511)
[INFO] [daemon]         at java.base/sun.nio.ch.NioSocketImpl.bind(NioSocketImpl.java:641)
[INFO] [daemon]         at java.base/java.net.ServerSocket.bind(ServerSocket.java:331)
[INFO] [daemon]         at java.base/java.net.ServerSocket.&lt;init&gt;(ServerSocket.java:227)
[INFO] [daemon]         at org.jetbrains.kotlin.daemon.common.LoopbackNetworkInterface$ServerLoopbackSocketFactory.createServerSocket(NetworkUtils.kt:69)
[INFO] [daemon]         at java.rmi/sun.rmi.transport.tcp.TCPEndpoint.newServerSocket(TCPEndpoint.java:662)
[INFO] [daemon]         at java.rmi/sun.rmi.transport.tcp.TCPTransport.listen(TCPTransport.java:299)
[INFO] [daemon]         ... 14 more
[ERROR] The daemon has terminated unexpectedly on startup attempt #1 with exit code: 1. The daemon process output:
    ... (53 more lines)
    54.         at java.base/sun.nio.ch.Net.bind0(Native Method)
    55.         at java.base/sun.nio.ch.Net.bind(Net.java:522)
    56.         at java.base/sun.nio.ch.Net.bind(Net.java:511)
    57.         at java.base/sun.nio.ch.NioSocketImpl.bind(NioSocketImpl.java:641)
    58.         at java.base/java.net.ServerSocket.bind(ServerSocket.java:331)
    59.         at java.base/java.net.ServerSocket.&lt;init&gt;(ServerSocket.java:227)
    60.         at org.jetbrains.kotlin.daemon.common.LoopbackNetworkInterface$ServerLoopbackSocketFactory.createServerSocket(NetworkUtils.kt:69)
    61.         at java.rmi/sun.rmi.transport.tcp.TCPEndpoint.newServerS</pre>

tika
<pre>patching file tika-core/src/main/java/org/apache/tika/utils/XMLReaderUtils.java
Hunk #1 succeeded at 295 (offset -13 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
[INFO] Scanning for projects...
[ERROR] [ERROR] Some problems were encountered while processing the POMs:
[ERROR] &#x27;dependencyManagement.dependencies.dependency.(groupId:artifactId:type:classifier)&#x27; must be unique: org.apache.zookeeper:zookeeper:jar -&gt; duplicate declaration of version ${zookeeper.version} @ org.apache.tika:tika-parent:2.9.3, /nix/var/nix/builds/nix-75513-3459622029/source/tika-parent/pom.xml, line 880, column 19
 @
[ERROR] The build could not read 1 project -&gt; [Help 1]
[ERROR]
[ERROR]   The project org.apache.tika:tika:2.9.3 (/nix/var/nix/builds/nix-75513-3459622029/source/pom.xml) has 1 error
[ERROR]     &#x27;dependencyManagement.dependencies.dependency.(groupId:artifactId:type:classifier)&#x27; must be unique: org.apache.zookeeper:zookeeper:jar -&gt; duplicate declaration of version ${zookeeper.version} @ org.apache.tika:tika-parent:2.9.3, /nix/var/nix/builds/nix-75513-3459622029/source/tika-parent/pom.xml, line 880, column 19
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/ProjectBuildingException</pre>

tuxguitar
<pre>
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/mojo/maven-metadata.xml
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/plugins/maven-metadata.xml
[WARNING] Could not transfer metadata org.apache.maven.plugins/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[WARNING] Could not transfer metadata org.codehaus.mojo/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[WARNING] org.apache.maven.plugins/maven-metadata.xml failed to transfer from https://repo.maven.apache.org/maven2 during a previous attempt. This failure was cached in the local repository and resolution will not be reattempted until the update interval of central has elapsed or updates are forced. Original error: Could not transfer metadata org.apache.maven.plugins/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[WARNING] org.codehaus.mojo/maven-metadata.xml failed to transfer from https://repo.maven.apache.org/maven2 during a previous attempt. This failure was cached in the local repository and resolution will not be reattempted until the update interval of central has elapsed or updates are forced. Original error: Could not transfer metadata org.codehaus.mojo/maven-metadata.xml from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org
[INFO] ------------------------------------------------------------------------
[ERROR] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.357 s
[INFO] Finished at: 2026-10-19T16:10:38Z
[INFO] ------------------------------------------------------------------------
[ERROR] No plugin found for prefix &#x27;install&#x27; in the current project and in the plugin groups [org.apache.maven.plugins, org.codehaus.mojo] available from the repositories [local (/nix/var/nix/builds/nix-12794-3982451395/source/.m2), central (https://repo.maven.apache.org/maven2)] -&gt; [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/NoPluginFoundForPrefixException</pre>

ghidra-extensions.ghidra-delinker-extension
<pre>2026-10-19T16:20:17.770+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=3c9d7fcb-2f91-4877-bf7e-e2a55facde13,javaHome=/nix/store/xr0h7rmm6a91nnsrsyp9xa5wnsb9qh70-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-32329-3600843396/tmp.9kJlHmXYat/daemon,pid=32428,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-32329-3600843396/tmp.Tn2wn5dNQU/keystore,-Djavax.net.ssl.trustStorePassword=OAHUZ7ICHM35SWVS,-Duser.country=001,-Duser.language=en,-Duser.variant]
2026-10-19T16:20:17.770+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [db2268a1-4488-473e-97f9-103ad72dc48d port:61748, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=3c9d7fcb-2f91-4877-bf7e-e2a55facde13,javaHome=/nix/store/xr0h7rmm6a91nnsrsyp9xa5wnsb9qh70-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-32329-3600843396/tmp.9kJlHmXYat/daemon,pid=32428,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-32329-3600843396/tmp.Tn2wn5dNQU/keystore,-Djavax.net.ssl.trustStorePassword=OAHUZ7ICHM35SWVS,-Duser.country=001,-Duser.language=en,-Duser.variant]
2026-10-19T16:20:17.777+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-10-19T16:20:17.780+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-10-19T16:20:17.780+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-10-19T16:20:17.782+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-10-19T16:20:17.783+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-10-19T16:20:17.786+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-10-19T16:20:17.786+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-10-19T16:20:17.787+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-10-19T16:20:17.795+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-10-19T16:20:17.797+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-10-19T16:20:17.797+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
