Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584896;
	b=Rk8dVDCz+3MLOCj2Rg4LVCAjM1+8/KnkUgS7uLZxGFQdnpGg9RtyAhfFfAHGqsGf4IB/
	 F/u6ltZ4ikdvgR6oZn9JitB1WXxsiaK9FzqtbcojH34CuTCdOThTY5UF6LpXZopMFl3DI
	 WkqXXohPSeRQMW5iqyRBTFiHhKCMm2OjYoS3g3YT0GctAmjOZVxs3uuxjvL5YCBS3rS8v
	 xd7rKjrkSEt6BMdbFuQguVWMxg7knzGANLLOhZY/aHBrmuwEeP27uvkTuugOPveP6mZlg
	 IeaNBZL/ApNSeLgxJ8bZe5mzgF0vUwJttXGIgCJVrZjj3CTAJxXRtZlyVmoJc8FBolw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
	b=eFN9QpeYKJOdSUFkqVnwXOqGuKLD/i8JXTr+fUtfLi/yb2BS7t0BpyKAUDYQZKdaFf3g
	 5AyjIhrg1yeDVKRL7yDQxT9X3aoc3Pk2gNw/WLIxkFAD/BP7WyECYOdHebnoMdfom1+Ax
	 Qd6akFbSUTyddz4STwV6Gu6WELvWQ8wr3Q8cJlvC3IbNy+5NgBeZHXyRI3/jnXoisL7N5
	 DdE0rWf4ClhQCd/dj4Y0zb7I9EqC4g5J47ILXT+L+oVkgciNWcVmf+TQpCThZ6s1VAUML
	 vlGdXZEyRF/KIbfuBPWm/6pOkkTU3FZ1BvSQgD4rp9aZfWXcQfKJx9xAonoHMogTAXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="D8kT/BAF";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783EE606A330
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783EE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D8kT/BAF
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so4473098eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584896; x=1797189696; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
        b=D8kT/BAFsPhNLcBkyLBdeWRf5Amnf3Lm0ueorXQLZ8YO3xT4J47FUyLtSlRYyoWLzO
         0YAzLo1dtpr+VjoDt6Cvg4xXsJFqm3cRU3qGM74ZOW8yGJ4Y+scbu9u/NooRyGAh620a
         P5M8YdkODSwcihv9YbVOPEi/h2TzlxxjK0fLW9hN7VcfhwnvtJdAJT8TFjXUqonvT1pm
         sslvEyNeqfwrjSp2gWxlLtCCjtTTIzd/C0iWLec/HbCzRGMD5pG+HAyoom7EdG12x7dv
         7Z5vmqoTvNxR1YQeQCTdh3a81l8q5VvP7DZuJay9vUvmaqgKkRA7XrArRDWup6dwa0xo
         dB6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584896; x=1797189696;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
        b=qsPLgrkCdzYhnCEcoFvpTNyOKmwFynZ0EDLhh/b835/CwHCfRa9OZaBoVISji55kdL
         +CrOBGXkwO6tZYjUX2Xbtx5iQ/LZHrDm1nDp0pWze1n6DxMl/NjgpobvcYCUXad6Ppva
         p10CHFFgB0suuuPF9IFueFKKWSUWZd4HTsO1I/qmh9eGf9Pxk2/CP1S2kVyPBvqlyIdE
         rb3E4Vxan64/XefhKh2QFRSQOrQbB74OX/DXdwjvXTy8CXLoAoZ03FpcKQp0SEKh/ahu
         N7N2PBWC/pLM/3a3VdwaKMUViKthuIOloM8QE28S90f5dp71ppV68SRw8a++1Akei1IO
         LLJg==
X-Forwarded-Encrypted: i=1; AL+hErFoPUKtWaogw+uZQaMxHsX4cI++dg15K1qOCJkv9u7rCH+PPgGgmaxSI4o89+nIS2P9ddZT5KsI7Bvhp+YPYJf0@vger.kernel.org
X-Gm-Message-State: APuU4Z8jrThCgRPlUwYS4jkG/kO6tnSIiXk+01VeOleGpSibvQyLhMaK
	TPZU3CXSHXqW3lPUuyEQGjN6cmyNXEB0Yz4NKUHUe2iMPKRouP8zghnI8QXkyCJTGArjJ/WJ53M
	d/ElZBW8YXw==
X-Received: from dlgx12-n2.prod.google.com ([2002:a05:701a:cccc:20b0:1b5:bced:4299])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2509:b0:1b5:aa3f:5ed6
 with SMTP id a92af1059eb24-1b5d70e16d7mr8436329c88.18.1796584895339; Sun, 06
 Dec 2026 11:21:35 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:05 -0800
In-Reply-To: <20261206192116.139444-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206192116.139444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206192116.139444-4-irogers@google.com>
Subject: [PATCH 03/13] perf test: Use absolute paths in common/settings.sh
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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

