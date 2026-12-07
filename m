Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612331;
	b=aGE8er8TPex/8fBHRc/O+jN42WmpY5z9M7sfiIMGkEYu1rYBjHXZW4ZBLWVDpfEwxMTG
	 UqVqu/RlG7f25PQt9lZ4h3km0zDdih1D38i7rOjcuDhIrDNfFCyTOGUp10G5jnDPKaP2k
	 3DmJnPkBzuLOPij28lXdasC2+rY2m+rEyMrTJYOf+TkSsmciaht1DqfJRHXIW4wRuLwdO
	 GBUv4bTxU/fzvSG9gG3Q0dJA8iDiR+rBdGhBg7cNecdG5FL3w6xM7bOeaSDhVzQ7Oszuk
	 iyT5V1dy3UX3axarGLIJrcubUiml87GOyo+weKQnLkS/qUHz2omyFGY6h5JPkZoIuLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
	b=k9byqA4juU4sDBG8I4foCkR4fCRZXNDO5hAijCH0rYBYJv6JXsnrwob0UaV7ZCFwPwxO
	 AxCSp1JCHwyZylCCD6LfR8cgvYTQ2mwYKj1VCIo/Fdi41gbNEMf3hT0lfCl8NUx3u9CXO
	 kMfhc7gQsSDvG1ZvxGJMreEvbKDZqam6GUVnFbjIOj7E5aWMLxThXRnhCX5/oZjtULL5s
	 wRtwekBGBNdwrG2f3WWKSRgbX0gMk3eUCnMGWQYgdZ9mSA9qTDHUvEVVeSlWgUvHJVIJS
	 M0Ntrk1ezmSW70S1BJYrZ4RvndJHAmjnMGvzR96k5+bLscdWi8iVMG3t3C6tSK2OpqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDC3cex0;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA17606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDC3cex0
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so9521470c88.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612330; x=1797217130; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
        b=MDC3cex0DyBkdYT0/1+obBTy/uskaRsiTnsoU5AaHdyOSUc6al1PAPLydJicONkStb
         RIvx5f5UIJ/Ry0eXs7Ij47vEFrhYBEOU7HEJ9eIGE6owjv6SnF/MM4b8epsFTzaxcDfp
         1Dr+O1NEw9xSxrg7Bugr4Ub4Q0jeiHNSdhtFV24guBz9pEtPKQ33d4QauRyMqM2DCb3F
         YByJpmB9zWsI66EZFRIrm54DkRU4fsjtgGFtR8VWrEx5UVlcOqRwbCsynz3Milm6nGS7
         M/82tl9MDSMdj7TYT0vEsKNAxOV/3jya8LFy5DLMTDk6pQj/7QidveL7az64yJEmbV8b
         NVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612330; x=1797217130;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
        b=d3r0QguHc6B9+e4vnzKHyx1joECw/NxxDlktHrlZI9NtwRbGaYt5Z/MDwmeKvKvkt5
         o6dGAffiOuRd0L5Gnv7JbBdgxQ418yIaA+NnQiF5gN9YvUAKuVVrKoWkz0U4q0zU/0/A
         fDIrOaOXmLLKmHh8Ui/TqNu9CLkMb1QzvPlcNUJcgMF5Lnx0LSC1dHqR7mUja8QwdfL8
         k5AXGEO+jcFxGzJA7QNjExK7RAtaDqHzIKuDgwri2g7QDyKYoKxvMuVkI/8/PXuZR1lt
         S1i921eaeZqn2/zTFxjqjaO7eqyCr8PqP8rnA+YtQsaB5lu+K9gHj0CeRu2rMRHX147R
         NRsQ==
X-Forwarded-Encrypted: i=1; AL+hErFw5SQPTZpB4Uh97iB3GkyaCkkbaCn/T/3Qxa6YO2TYC5bbz3f42+AEJrOqIpUvEuc5wRmObxvz4Ow/RQeBT1tv@vger.kernel.org
X-Gm-Message-State: AB4q+uGc3eeexxDQVVEfkbjsEK9kHC4lVoPSKDjzYTCrvoTGlY772QPu
	vbI5Uqla+ej7/hJ5JtB0Wz4teIMVr1vfGFbRsqE3vvy9Yu7EJiR12MfK6Ekt8AxPc3thyagy9TQ
	h4YHpvdq6mA==
X-Received: from dyw22.prod.google.com ([2002:a05:7300:8816:b0:36a:16ac:9308])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:2a16:b0:386:2184:42a7
 with SMTP id 5a478bee46e88-387520d0570mr10470268eec.10.1796612329530; Sun, 06
 Dec 2026 18:58:49 -0800 (PST)
Date: Sun,  6 Dec 2026 18:57:59 -0800
In-Reply-To: <20261207025812.925633-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207025812.925633-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025812.925633-4-irogers@google.com>
Subject: [PATCH v2 03/16] perf test: Use absolute paths in common/settings.sh
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

common/settings.sh checks for ./common and sources
../common/parametrization*.sh relative to the current working directory.
When perftool-testsuite scripts are executed directly by perf test
without a wrapper changing into the test subdirectory, this prevents
parametrization files under tools/perf/tests/shell/common/ from being
found and could source untrusted scripts from ../common/ relative to the
caller's working directory.

Anchor both the directory check and parametrization sourcing to DIR_PATH,
which is already resolved to the canonical directory of the running test
script.

Fixes: 241f21be7d0f ("perf test perftool_testsuite: Use absolute paths")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/common/settings.sh | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/perf/tests/shell/common/settings.sh b/tools/perf/tests/shell/common/settings.sh
index cba1b338f96f..9567a5a65f95 100644
--- a/tools/perf/tests/shell/common/settings.sh
+++ b/tools/perf/tests/shell/common/settings.sh
@@ -92,14 +92,15 @@ fi
 
 
 #### test parametrization
-if [ ! -d ./common ]; then
+if [ ! -d "$DIR_PATH/common" ]; then
 	# set parameters based on runmode
-	if [ -f ../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh ]; then
+	if [ -f "$DIR_PATH/../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh" ]; then
 		# shellcheck source=/dev/null
-		. ../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh
+		. "$DIR_PATH/../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh"
 	fi
 	# if some parameters haven't been set until now, set them to default
-	if [ -f ../common/parametrization.sh ]; then
-		. ../common/parametrization.sh
+	if [ -f "$DIR_PATH/../common/parametrization.sh" ]; then
+		# shellcheck source=/dev/null
+		. "$DIR_PATH/../common/parametrization.sh"
 	fi
 fi
-- 
2.56.1.915.g69d5ec7298-goog

