From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] perlPackages.Plack: 1.0050 -> 1.0053
Date: Thu, 30 Apr 2026 00:19:07 +0000
Message-ID: <514906.c4348517675@nixpkgs.nixlore.dev>
In-Reply-To: <514906@nixpkgs.nixlore.dev>
References: <514906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514906#issuecomment-4348517675
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514906`
Commit: `c500a634b5b8579d2e9f3fe6d22569d5b3fb4abf`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hydra
- hydra.doc

  :white_check_mark: 301 packages built:

- nix-serve
- perl538Packages.CacheKyotoTycoon
- perl538Packages.CacheKyotoTycoon.devdoc
- perl538Packages.CatalystActionREST
- perl538Packages.CatalystActionREST.devdoc
- perl538Packages.CatalystActionRenderView
- perl538Packages.CatalystActionRenderView.devdoc
- perl538Packages.CatalystAuthenticationCredentialHTTP
- perl538Packages.CatalystAuthenticationCredentialHTTP.devdoc
- perl538Packages.CatalystAuthenticationStoreDBIxClass
- perl538Packages.CatalystAuthenticationStoreDBIxClass.devdoc
- perl538Packages.CatalystAuthenticationStoreHtpasswd
- perl538Packages.CatalystAuthenticationStoreHtpasswd.devdoc
- perl538Packages.CatalystAuthenticationStoreLDAP
- perl538Packages.CatalystAuthenticationStoreLDAP.devdoc
- perl538Packages.CatalystComponentInstancePerContext
- perl538Packages.CatalystComponentInstancePerContext.devdoc
- perl538Packages.CatalystControllerHTMLFormFu
- perl538Packages.CatalystControllerHTMLFormFu.devdoc
- perl538Packages.CatalystControllerPOD
- perl538Packages.CatalystControllerPOD.devdoc
- perl538Packages.CatalystDevel
- perl538Packages.CatalystDevel.devdoc
- perl538Packages.CatalystDispatchTypeRegex
- perl538Packages.CatalystDispatchTypeRegex.devdoc
- perl538Packages.CatalystModelDBICSchema
- perl538Packages.CatalystModelDBICSchema.devdoc
- perl538Packages.CatalystPluginAccessLog
- perl538Packages.CatalystPluginAccessLog.devdoc
- perl538Packages.CatalystPluginAuthentication
- perl538Packages.CatalystPluginAuthentication.devdoc
- perl538Packages.CatalystPluginAuthorizationACL
- perl538Packages.CatalystPluginAuthorizationACL.devdoc
- perl538Packages.CatalystPluginAuthorizationRoles
- perl538Packages.CatalystPluginAuthorizationRoles.devdoc
- perl538Packages.CatalystPluginCache
- perl538Packages.CatalystPluginCache.devdoc
- perl538Packages.CatalystPluginCacheHTTP
- perl538Packages.CatalystPluginCacheHTTP.devdoc
- perl538Packages.CatalystPluginCaptcha
- perl538Packages.CatalystPluginCaptcha.devdoc
- perl538Packages.CatalystPluginConfigLoader
- perl538Packages.CatalystPluginConfigLoader.devdoc
- perl538Packages.CatalystPluginFormValidator
- perl538Packages.CatalystPluginFormValidator.devdoc
- perl538Packages.CatalystPluginFormValidatorSimple
- perl538Packages.CatalystPluginFormValidatorSimple.devdoc
- perl538Packages.CatalystPluginPrometheusTiny
- perl538Packages.CatalystPluginPrometheusTiny.devdoc
- perl538Packages.CatalystPluginSession
- perl538Packages.CatalystPluginSession.devdoc
- perl538Packages.CatalystPluginSessionDynamicExpiry
- perl538Packages.CatalystPluginSessionDynamicExpiry.devdoc
- perl538Packages.CatalystPluginSessionStateCookie
- perl538Packages.CatalystPluginSessionStateCookie.devdoc
- perl538Packages.CatalystPluginSessionStoreFastMmap
- perl538Packages.CatalystPluginSessionStoreFastMmap.devdoc
- perl538Packages.CatalystPluginSessionStoreFile
- perl538Packages.CatalystPluginSessionStoreFile.devdoc
- perl538Packages.CatalystPluginSmartURI
- perl538Packages.CatalystPluginSmartURI.devdoc
- perl538Packages.CatalystPluginStackTrace
- perl538Packages.CatalystPluginStackTrace.devdoc
- perl538Packages.CatalystPluginStaticSimple
- perl538Packages.CatalystPluginStaticSimple.devdoc
- perl538Packages.CatalystPluginStatusMessage
- perl538Packages.CatalystPluginStatusMessage.devdoc
- perl538Packages.CatalystRuntime
- perl538Packages.CatalystRuntime.devdoc
- perl538Packages.CatalystTraitForRequestProxyBase
- perl538Packages.CatalystTraitForRequestProxyBase.devdoc
- perl538Packages.CatalystViewCSV
- perl538Packages.CatalystViewCSV.devdoc
- perl538Packages.CatalystViewDownload
- perl538Packages.CatalystViewDownload.devdoc
- perl538Packages.CatalystViewJSON
- perl538Packages.CatalystViewJSON.devdoc
- perl538Packages.CatalystViewTT
- perl538Packages.CatalystViewTT.devdoc
- perl538Packages.CatalystXComponentTraits
- perl538Packages.CatalystXComponentTraits.devdoc
- perl538Packages.CatalystXRoleApplicator
- perl538Packages.CatalystXRoleApplicator.devdoc
- perl538Packages.CatalystXScriptServerStarman
- perl538Packages.CatalystXScriptServerStarman.devdoc
- perl538Packages.Catmandu
- perl538Packages.Catmandu.devdoc
- perl538Packages.Corona
- perl538Packages.Corona.devdoc
- perl538Packages.Furl
- perl538Packages.Furl.devdoc
- perl538Packages.HTMLMasonPSGIHandler
- perl538Packages.HTMLMasonPSGIHandler.devdoc
- perl538Packages.LWPUserAgentDNSHosts
- perl538Packages.LWPUserAgentDNSHosts.devdoc
- perl538Packages.NetAmazonS3
- perl538Packages.NetAmazonS3.devdoc
- perl538Packages.Plack
- perl538Packages.Plack.devdoc
- perl538Packages.PlackAppProxy
- perl538Packages.PlackAppProxy.devdoc
- perl538Packages.PlackMiddlewareAuthDigest
- perl538Packages.PlackMiddlewareAuthDigest.devdoc
- perl538Packages.PlackMiddlewareConsoleLogger
- perl538Packages.PlackMiddlewareConsoleLogger.devdoc
- perl538Packages.PlackMiddlewareDebug
- perl538Packages.PlackMiddlewareDebug.devdoc
- perl538Packages.PlackMiddlewareDeflater
- perl538Packages.PlackMiddlewareDeflater.devdoc
- perl538Packages.PlackMiddlewareFixMissingBodyInRedirect
- perl538Packages.PlackMiddlewareFixMissingBodyInRedirect.devdoc
- perl538Packages.PlackMiddlewareHeader
- perl538Packages.PlackMiddlewareHeader.devdoc
- perl538Packages.PlackMiddlewareMethodOverride
- perl538Packages.PlackMiddlewareMethodOverride.devdoc
- perl538Packages.PlackMiddlewareRemoveRedundantBody
- perl538Packages.PlackMiddlewareRemoveRedundantBody.devdoc
- perl538Packages.PlackMiddlewareReverseProxy
- perl538Packages.PlackMiddlewareReverseProxy.devdoc
- perl538Packages.PlackMiddlewareSession
- perl538Packages.PlackMiddlewareSession.devdoc
- perl538Packages.PlackTestExternalServer
- perl538Packages.PlackTestExternalServer.devdoc
- perl538Packages.PrometheusTiny
- perl538Packages.PrometheusTiny.devdoc
- perl538Packages.PrometheusTinyShared
- perl538Packages.PrometheusTinyShared.devdoc
- perl538Packages.SeleniumRemoteDriver
- perl538Packages.SeleniumRemoteDriver.devdoc
- perl538Packages.Starlet
- perl538Packages.Starlet.devdoc
- perl538Packages.Starman
- perl538Packages.Starman.devdoc
- perl538Packages.TaskCatalystTutorial
- perl538Packages.TaskCatalystTutorial.devdoc
- perl538Packages.TaskPlack
- perl538Packages.TaskPlack.devdoc
- perl538Packages.TestFakeHTTPD
- perl538Packages.TestFakeHTTPD.devdoc
- perl538Packages.TestLWPUserAgent
- perl538Packages.TestLWPUserAgent.devdoc
- perl538Packages.TestWWWMechanizeCatalyst
- perl538Packages.TestWWWMechanizeCatalyst.devdoc
- perl538Packages.TestWWWMechanizePSGI
- perl538Packages.TestWWWMechanizePSGI.devdoc
- perl538Packages.Twiggy
- perl538Packages.Twiggy.devdoc
- perl538Packages.WebMachine
- perl538Packages.WebMachine.devdoc
- perlPackages.CacheKyotoTycoon (perl540Packages.CacheKyotoTycoon)
- perlPackages.CacheKyotoTycoon.devdoc (perl540Packages.CacheKyotoTycoon.devdoc)
- perlPackages.CatalystActionREST (perl540Packages.CatalystActionREST)
- perlPackages.CatalystActionREST.devdoc (perl540Packages.CatalystActionREST.devdoc)
- perlPackages.CatalystActionRenderView (perl540Packages.CatalystActionRenderView)
- perlPackages.CatalystActionRenderView.devdoc (perl540Packages.CatalystActionRenderView.devdoc)
- perlPackages.CatalystAuthenticationCredentialHTTP (perl540Packages.CatalystAuthenticationCredentialHTTP)
- perlPackages.CatalystAuthenticationCredentialHTTP.devdoc (perl540Packages.CatalystAuthenticationCredentialHTTP.devdoc)
- perlPackages.CatalystAuthenticationStoreDBIxClass (perl540Packages.CatalystAuthenticationStoreDBIxClass)
- perlPackages.CatalystAuthenticationStoreDBIxClass.devdoc (perl540Packages.CatalystAuthenticationStoreDBIxClass.devdoc)
- perlPackages.CatalystAuthenticationStoreHtpasswd (perl540Packages.CatalystAuthenticationStoreHtpasswd)
- perlPackages.CatalystAuthenticationStoreHtpasswd.devdoc (perl540Packages.CatalystAuthenticationStoreHtpasswd.devdoc)
- perlPackages.CatalystAuthenticationStoreLDAP (perl540Packages.CatalystAuthenticationStoreLDAP)
- perlPackages.CatalystAuthenticationStoreLDAP.devdoc (perl540Packages.CatalystAuthenticationStoreLDAP.devdoc)
- perlPackages.CatalystComponentInstancePerContext (perl540Packages.CatalystComponentInstancePerContext)
- perlPackages.CatalystComponentInstancePerContext.devdoc (perl540Packages.CatalystComponentInstancePerContext.devdoc)
- perlPackages.CatalystControllerHTMLFormFu (perl540Packages.CatalystControllerHTMLFormFu)
- perlPackages.CatalystControllerHTMLFormFu.devdoc (perl540Packages.CatalystControllerHTMLFormFu.devdoc)
- perlPackages.CatalystControllerPOD (perl540Packages.CatalystControllerPOD)
- perlPackages.CatalystControllerPOD.devdoc (perl540Packages.CatalystControllerPOD.devdoc)
- perlPackages.CatalystDevel (perl540Packages.CatalystDevel)
- perlPackages.CatalystDevel.devdoc (perl540Packages.CatalystDevel.devdoc)
- perlPackages.CatalystDispatchTypeRegex (perl540Packages.CatalystDispatchTypeRegex)
- perlPackages.CatalystDispatchTypeRegex.devdoc (perl540Packages.CatalystDispatchTypeRegex.devdoc)
- perlPackages.CatalystModelDBICSchema (perl540Packages.CatalystModelDBICSchema)
- perlPackages.CatalystModelDBICSchema.devdoc (perl540Packages.CatalystModelDBICSchema.devdoc)
- perlPackages.CatalystPluginAccessLog (perl540Packages.CatalystPluginAccessLog)
- perlPackages.CatalystPluginAccessLog.devdoc (perl540Packages.CatalystPluginAccessLog.devdoc)
- perlPackages.CatalystPluginAuthentication (perl540Packages.CatalystPluginAuthentication)
- perlPackages.CatalystPluginAuthentication.devdoc (perl540Packages.CatalystPluginAuthentication.devdoc)
- perlPackages.CatalystPluginAuthorizationACL (perl540Packages.CatalystPluginAuthorizationACL)
- perlPackages.CatalystPluginAuthorizationACL.devdoc (perl540Packages.CatalystPluginAuthorizationACL.devdoc)
- perlPackages.CatalystPluginAuthorizationRoles (perl540Packages.CatalystPluginAuthorizationRoles)
- perlPackages.CatalystPluginAuthorizationRoles.devdoc (perl540Packages.CatalystPluginAuthorizationRoles.devdoc)
- perlPackages.CatalystPluginCache (perl540Packages.CatalystPluginCache)
- perlPackages.CatalystPluginCache.devdoc (perl540Packages.CatalystPluginCache.devdoc)
- perlPackages.CatalystPluginCacheHTTP (perl540Packages.CatalystPluginCacheHTTP)
- perlPackages.CatalystPluginCacheHTTP.devdoc (perl540Packages.CatalystPluginCacheHTTP.devdoc)
- perlPackages.CatalystPluginCaptcha (perl540Packages.CatalystPluginCaptcha)
- perlPackages.CatalystPluginCaptcha.devdoc (perl540Packages.CatalystPluginCaptcha.devdoc)
- perlPackages.CatalystPluginConfigLoader (perl540Packages.CatalystPluginConfigLoader)
- perlPackages.CatalystPluginConfigLoader.devdoc (perl540Packages.CatalystPluginConfigLoader.devdoc)
- perlPackages.CatalystPluginFormValidator (perl540Packages.CatalystPluginFormValidator)
- perlPackages.CatalystPluginFormValidator.devdoc (perl540Packages.CatalystPluginFormValidator.devdoc)
- perlPackages.CatalystPluginFormValidatorSimple (perl540Packages.CatalystPluginFormValidatorSimple)
- perlPackages.CatalystPluginFormValidatorSimple.devdoc (perl540Packages.CatalystPluginFormValidatorSimple.devdoc)
- perlPackages.CatalystPluginPrometheusTiny (perl540Packages.CatalystPluginPrometheusTiny)
- perlPackages.CatalystPluginPrometheusTiny.devdoc (perl540Packages.CatalystPluginPrometheusTiny.devdoc)
- perlPackages.CatalystPluginSession (perl540Packages.CatalystPluginSession)
- perlPackages.CatalystPluginSession.devdoc (perl540Packages.CatalystPluginSession.devdoc)
- perlPackages.CatalystPluginSessionDynamicExpiry (perl540Packages.CatalystPluginSessionDynamicExpiry)
- perlPackages.CatalystPluginSessionDynamicExpiry.devdoc (perl540Packages.CatalystPluginSessionDynamicExpiry.devdoc)
- perlPackages.CatalystPluginSessionStateCookie (perl540Packages.CatalystPluginSessionStateCookie)
- perlPackages.CatalystPluginSessionStateCookie.devdoc (perl540Packages.CatalystPluginSessionStateCookie.devdoc)
- perlPackages.CatalystPluginSessionStoreFastMmap (perl540Packages.CatalystPluginSessionStoreFastMmap)
- perlPackages.CatalystPluginSessionStoreFastMmap.devdoc (perl540Packages.CatalystPluginSessionStoreFastMmap.devdoc)
- perlPackages.CatalystPluginSessionStoreFile (perl540Packages.CatalystPluginSessionStoreFile)
- perlPackages.CatalystPluginSessionStoreFile.devdoc (perl540Packages.CatalystPluginSessionStoreFile.devdoc)
- perlPackages.CatalystPluginSmartURI (perl540Packages.CatalystPluginSmartURI)
- perlPackages.CatalystPluginSmartURI.devdoc (perl540Packages.CatalystPluginSmartURI.devdoc)
- perlPackages.CatalystPluginStackTrace (perl540Packages.CatalystPluginStackTrace)
- perlPackages.CatalystPluginStackTrace.devdoc (perl540Packages.CatalystPluginStackTrace.devdoc)
- perlPackages.CatalystPluginStaticSimple (perl540Packages.CatalystPluginStaticSimple)
- perlPackages.CatalystPluginStaticSimple.devdoc (perl540Packages.CatalystPluginStaticSimple.devdoc)
- perlPackages.CatalystPluginStatusMessage (perl540Packages.CatalystPluginStatusMessage)
- perlPackages.CatalystPluginStatusMessage.devdoc (perl540Packages.CatalystPluginStatusMessage.devdoc)
- perlPackages.CatalystRuntime (perl540Packages.CatalystRuntime)
- perlPackages.CatalystRuntime.devdoc (perl540Packages.CatalystRuntime.devdoc)
- perlPackages.CatalystTraitForRequestProxyBase (perl540Packages.CatalystTraitForRequestProxyBase)
- perlPackages.CatalystTraitForRequestProxyBase.devdoc (perl540Packages.CatalystTraitForRequestProxyBase.devdoc)
- perlPackages.CatalystViewCSV (perl540Packages.CatalystViewCSV)
- perlPackages.CatalystViewCSV.devdoc (perl540Packages.CatalystViewCSV.devdoc)
- perlPackages.CatalystViewDownload (perl540Packages.CatalystViewDownload)
- perlPackages.CatalystViewDownload.devdoc (perl540Packages.CatalystViewDownload.devdoc)
- perlPackages.CatalystViewJSON (perl540Packages.CatalystViewJSON)
- perlPackages.CatalystViewJSON.devdoc (perl540Packages.CatalystViewJSON.devdoc)
- perlPackages.CatalystViewTT (perl540Packages.CatalystViewTT)
- perlPackages.CatalystViewTT.devdoc (perl540Packages.CatalystViewTT.devdoc)
- perlPackages.CatalystXComponentTraits (perl540Packages.CatalystXComponentTraits)
- perlPackages.CatalystXComponentTraits.devdoc (perl540Packages.CatalystXComponentTraits.devdoc)
- perlPackages.CatalystXRoleApplicator (perl540Packages.CatalystXRoleApplicator)
- perlPackages.CatalystXRoleApplicator.devdoc (perl540Packages.CatalystXRoleApplicator.devdoc)
- perlPackages.CatalystXScriptServerStarman (perl540Packages.CatalystXScriptServerStarman)
- perlPackages.CatalystXScriptServerStarman.devdoc (perl540Packages.CatalystXScriptServerStarman.devdoc)
- perlPackages.Catmandu (perl540Packages.Catmandu)
- perlPackages.Catmandu.devdoc (perl540Packages.Catmandu.devdoc)
- perlPackages.Corona (perl540Packages.Corona)
- perlPackages.Corona.devdoc (perl540Packages.Corona.devdoc)
- perlPackages.Furl (perl540Packages.Furl)
- perlPackages.Furl.devdoc (perl540Packages.Furl.devdoc)
- perlPackages.HTMLMasonPSGIHandler (perl540Packages.HTMLMasonPSGIHandler)
- perlPackages.HTMLMasonPSGIHandler.devdoc (perl540Packages.HTMLMasonPSGIHandler.devdoc)
- perlPackages.LWPUserAgentDNSHosts (perl540Packages.LWPUserAgentDNSHosts)
- perlPackages.LWPUserAgentDNSHosts.devdoc (perl540Packages.LWPUserAgentDNSHosts.devdoc)
- perlPackages.NetAmazonS3 (perl540Packages.NetAmazonS3)
- perlPackages.NetAmazonS3.devdoc (perl540Packages.NetAmazonS3.devdoc)
- perlPackages.Plack (perl540Packages.Plack)
- perlPackages.Plack.devdoc (perl540Packages.Plack.devdoc)
- perlPackages.PlackAppProxy (perl540Packages.PlackAppProxy)
- perlPackages.PlackAppProxy.devdoc (perl540Packages.PlackAppProxy.devdoc)
- perlPackages.PlackMiddlewareAuthDigest (perl540Packages.PlackMiddlewareAuthDigest)
- perlPackages.PlackMiddlewareAuthDigest.devdoc (perl540Packages.PlackMiddlewareAuthDigest.devdoc)
- perlPackages.PlackMiddlewareConsoleLogger (perl540Packages.PlackMiddlewareConsoleLogger)
- perlPackages.PlackMiddlewareConsoleLogger.devdoc (perl540Packages.PlackMiddlewareConsoleLogger.devdoc)
- perlPackages.PlackMiddlewareDebug (perl540Packages.PlackMiddlewareDebug)
- perlPackages.PlackMiddlewareDebug.devdoc (perl540Packages.PlackMiddlewareDebug.devdoc)
- perlPackages.PlackMiddlewareDeflater (perl540Packages.PlackMiddlewareDeflater)
- perlPackages.PlackMiddlewareDeflater.devdoc (perl540Packages.PlackMiddlewareDeflater.devdoc)
- perlPackages.PlackMiddlewareFixMissingBodyInRedirect (perl540Packages.PlackMiddlewareFixMissingBodyInRedirect)
- perlPackages.PlackMiddlewareFixMissingBodyInRedirect.devdoc (perl540Packages.PlackMiddlewareFixMissingBodyInRedirect.devdoc)
- perlPackages.PlackMiddlewareHeader (perl540Packages.PlackMiddlewareHeader)
- perlPackages.PlackMiddlewareHeader.devdoc (perl540Packages.PlackMiddlewareHeader.devdoc)
- perlPackages.PlackMiddlewareMethodOverride (perl540Packages.PlackMiddlewareMethodOverride)
- perlPackages.PlackMiddlewareMethodOverride.devdoc (perl540Packages.PlackMiddlewareMethodOverride.devdoc)
- perlPackages.PlackMiddlewareRemoveRedundantBody (perl540Packages.PlackMiddlewareRemoveRedundantBody)
- perlPackages.PlackMiddlewareRemoveRedundantBody.devdoc (perl540Packages.PlackMiddlewareRemoveRedundantBody.devdoc)
- perlPackages.PlackMiddlewareReverseProxy (perl540Packages.PlackMiddlewareReverseProxy)
- perlPackages.PlackMiddlewareReverseProxy.devdoc (perl540Packages.PlackMiddlewareReverseProxy.devdoc)
- perlPackages.PlackMiddlewareSession (perl540Packages.PlackMiddlewareSession)
- perlPackages.PlackMiddlewareSession.devdoc (perl540Packages.PlackMiddlewareSession.devdoc)
- perlPackages.PlackTestExternalServer (perl540Packages.PlackTestExternalServer)
- perlPackages.PlackTestExternalServer.devdoc (perl540Packages.PlackTestExternalServer.devdoc)
- perlPackages.PrometheusTiny (perl540Packages.PrometheusTiny)
- perlPackages.PrometheusTiny.devdoc (perl540Packages.PrometheusTiny.devdoc)
- perlPackages.PrometheusTinyShared (perl540Packages.PrometheusTinyShared)
- perlPackages.PrometheusTinyShared.devdoc (perl540Packages.PrometheusTinyShared.devdoc)
- perlPackages.SeleniumRemoteDriver (perl540Packages.SeleniumRemoteDriver)
- perlPackages.SeleniumRemoteDriver.devdoc (perl540Packages.SeleniumRemoteDriver.devdoc)
- perlPackages.Starlet (perl540Packages.Starlet)
- perlPackages.Starlet.devdoc (perl540Packages.Starlet.devdoc)
- perlPackages.Starman (perl540Packages.Starman)
- perlPackages.Starman.devdoc (perl540Packages.Starman.devdoc)
- perlPackages.TaskCatalystTutorial (perl540Packages.TaskCatalystTutorial)
- perlPackages.TaskCatalystTutorial.devdoc (perl540Packages.TaskCatalystTutorial.devdoc)
- perlPackages.TaskPlack (perl540Packages.TaskPlack)
- perlPackages.TaskPlack.devdoc (perl540Packages.TaskPlack.devdoc)
- perlPackages.TestFakeHTTPD (perl540Packages.TestFakeHTTPD)
- perlPackages.TestFakeHTTPD.devdoc (perl540Packages.TestFakeHTTPD.devdoc)
- perlPackages.TestLWPUserAgent (perl540Packages.TestLWPUserAgent)
- perlPackages.TestLWPUserAgent.devdoc (perl540Packages.TestLWPUserAgent.devdoc)
- perlPackages.TestWWWMechanizeCatalyst (perl540Packages.TestWWWMechanizeCatalyst)
- perlPackages.TestWWWMechanizeCatalyst.devdoc (perl540Packages.TestWWWMechanizeCatalyst.devdoc)
- perlPackages.TestWWWMechanizePSGI (perl540Packages.TestWWWMechanizePSGI)
- perlPackages.TestWWWMechanizePSGI.devdoc (perl540Packages.TestWWWMechanizePSGI.devdoc)
- perlPackages.Twiggy (perl540Packages.Twiggy)
- perlPackages.Twiggy.devdoc (perl540Packages.Twiggy.devdoc)
- perlPackages.WebMachine (perl540Packages.WebMachine)
- perlPackages.WebMachine.devdoc (perl540Packages.WebMachine.devdoc)
- public-inbox
- public-inbox.devdoc
- public-inbox.sa_config
- rt

---

Error logs: `x86_64-linux`

hydra
<pre>       CPU Time: 762.26 seconds (usr: 0.90s | sys: 0.19s | cusr: 540.06s | csys: 221.11s)
      CPU Usage: 1332%
    --&gt;  Result: FAILED  &lt;--

1..1
not ok 1 - Passed tests when run by yath
stderr:
test.pl: Defaulting $YATH_JOB_COUNT to $NIX_BUILD_CORES (64)
yath exited with 256

Summary of Failures:

2/2 testsuite  FAIL           58.50s   (exit status 255 or signal 127 SIGinvalid)

Ok:                1
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
