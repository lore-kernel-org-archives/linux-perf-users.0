Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584919;
	b=e6yczdUvU9oxUH6urVkC99jsDPygw9ODT0+IteSVJXSjoxv8Uc01YsjWxlTm0Gh9/ku5
	 tchbdRPfCD28w1fQ+zQ+4pA2TIa2RtgWJqfsHEeAEvGzs2DA0fJxdoJoLVkRsS60sOXZw
	 ulyFcfECjY45ozud7hlOLuiuxpowihTAhVw2GptaT9aef2tomWSiDDz8P+KlsrdUwltI6
	 oxIj1idn4NXuh3/jwBOKSizzWnr5RKe/GzfSbv2uPAnTpm0N0aPXjQtyxZjJsoCBWoXCa
	 pGcKGgGdSIZ5qm4IdS5uQASqElGMF6m97nbZtnzoUX248zNVvinXkpBipbF6hFkVuEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=smhJgAovuibQCFycytKczb39f0pSiOsHr560OIYR+Kw=;
	b=VBo2SLKpShsRBuqzUIJIsnuft7tn9b25oJUGZKJrXHocZATCrALlEKhYeVC2KfELRuax
	 R1MW4ItQCLBVYRzUzIv4DBBKdh6Ywdlubzg+DHTIFi9FfuoW7qn5xiEqhu1yEGlUUgP+X
	 i8aS7fN2DiWp8liYiP2G/0IGuzohiSLY7/50rsyq9DyD6RSrtjHoBBd+I+iwFMTZwchD4
	 nfCEBEFTfvrdF2GAIIwgSuv9E+mtB3AuKNOM6L5rkqUI1aaWN3/yU7x4khlDlyhfV6zvQ
	 4qr9YJXwhGs/f56WV54J0xAiKCwTmZKCVfuXP15VlfJ0XVmB8+FQ/rl+3yzCwP0sBGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gmg7YbUy;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33270606A335
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33270606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gmg7YbUy
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so4436451eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584918; x=1797189718; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smhJgAovuibQCFycytKczb39f0pSiOsHr560OIYR+Kw=;
        b=gmg7YbUyU3/6i2KwaS7qhaYhRhI2bJS5nhOEaBk4vk+WQtYpryIyFiQCrNFwojjzYt
         xZcBy4QeA8r7nLSVUTCizxu8JlY1W7J+Od0gIRkg7YhNJmE9kxYmIc3ySQX1+WLD5H9w
         Nuh3eb0C/ce222YFg95uRYIRSl06bzlfVRdnwQtXFPJ035ll0veXR/XhxcdPsIq+EHu6
         eMWRWVazrvaWV4hSr2SNYl/U0IoSHUt6I9dwoj/WS4eByO/kmHxLcxZ50/GSelczkzyo
         h+s7R+kMxTjdi4sHz1etdLa7DpC2X3G0SpQuLeAnsa2rpdSBx6XOyf+S3DbRHgvzalNG
         39iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584918; x=1797189718;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=smhJgAovuibQCFycytKczb39f0pSiOsHr560OIYR+Kw=;
        b=aqf4g+82nJO23DLFY1O0KVK+TrwFd6NBpcSz8MTLLWtfqAeUXJqFVJJPtWGtab4WkE
         XKOJBRUZ4sW8VuCbv21hyqxKJL1RN0fB53E1vM6b0OgPiqGOsauGS5cC0eitda65vtQ2
         wYfCerbDCB7Q3wvpE5ZaBpxPX2KpN31TvjyqTbHlhR8TZGlsmooGDLru0blF7aKbz0Fu
         8+qcN10KemCi1jA/iGZdC/O15BiSwfKPqmsF0CalhkSupBlGh14jftNLra4Z5f3FoOXp
         LwyWjYOGUWc6OgwQ/mYe/97ruodh7Zlxj91kdXi6KW7kDtJffytEr4fkOIKn0BHgrvxv
         hzcA==
X-Forwarded-Encrypted: i=1; AL+hErGs5PL4W8X6MkgjY+F8L9Y133FopD9VX1j8gCJ/2BK00/p/5egJaIRMXIAxBuzRBxBSkIASbWInEKZKXnWfZZ45@vger.kernel.org
X-Gm-Message-State: AB4q+uGC6F/67NTFxDFU14nYud40mNFPY+FYMC5fCW0Uyne4XUVm9EHM
	LMvwS7Sx2Bemd0SwV31VOXEAh4CGLHUlBvWy2Ruzi4gcrwvyN1Ye5Tf7CLrJeONXq4JvJG4xxVW
	sRp0Jc3B2jQ==
X-Received: from dyp1.prod.google.com ([2002:a05:693c:65c1:b0:387:1741:8d69])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:cf0f:b0:387:44ca:2d6
 with SMTP id 5a478bee46e88-387520af3bbmr8419464eec.8.1796584917969; Sun, 06
 Dec 2026 11:21:57 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:12 -0800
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
Message-ID: <20261206192116.139444-11-irogers@google.com>
Subject: [PATCH 10/13] perf test: Auto-create temporary run directory in common/settings.sh
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

When perftool-testsuite scripts are executed directly by perf test (or
standalone from the command line) without a wrapper setting
PERFSUITE_RUN_DIR, common/settings.sh currently falls back to writing
logs and temporary files into the current working directory.

Create an isolated temporary directory with mktemp -d when
PERFSUITE_RUN_DIR is unset and remove it on exit or termination signals
unless PERFTEST_KEEP_LOGS=y is set. Preserve the existing behavior when
an external caller provides PERFSUITE_RUN_DIR.

Also chain _perftest_cleanup on EXIT in base_probe/test_adding_kernel.sh
after sourcing lib/probe_vfs_getname.sh, which installs its own EXIT trap
and would otherwise clobber _perftest_cleanup and leak the temporary
directory.

This keeps temporary directory management local to perftool-testsuite
shell scripts without adding perftool-specific environment variables or
directory lifecycle logic to the C test harness.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../shell/base_probe/test_adding_kernel.sh    |  1 +
 tools/perf/tests/shell/common/settings.sh     | 48 ++++++++++++-------
 2 files changed, 33 insertions(+), 16 deletions(-)

diff --git a/tools/perf/tests/shell/base_probe/test_adding_kernel.sh b/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
index eadac837f108..2b2ea6e83f7d 100755
--- a/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
+++ b/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
@@ -20,6 +20,7 @@ TEST_RESULT=0
 . "$DIR_PATH/../common/init.sh"
 
 . "$DIR_PATH/../lib/probe_vfs_getname.sh"
+trap 'cleanup_probe_vfs_getname; _perftest_cleanup' EXIT
 
 TEST_PROBE=${TEST_PROBE:-"inode_permission"}
 
diff --git a/tools/perf/tests/shell/common/settings.sh b/tools/perf/tests/shell/common/settings.sh
index 9567a5a65f95..ac88753142f0 100644
--- a/tools/perf/tests/shell/common/settings.sh
+++ b/tools/perf/tests/shell/common/settings.sh
@@ -72,23 +72,39 @@ TEST_NAME=`basename $DIR_PATH | sed 's/base/perf/'`; export TEST_NAME
 MY_ARCH=`arch`; export MY_ARCH
 
 # storing logs and temporary files variables
-if [ -n "$PERFSUITE_RUN_DIR" ]; then
-	# when $PERFSUITE_RUN_DIR is set to something, all the logs and temp files will be placed there
-	# --> the $PERFSUITE_RUN_DIR/perf_something/examples and $PERFSUITE_RUN_DIR/perf_something/logs
-	#     dirs will be used for that
-	PERFSUITE_RUN_DIR=`readlink -f $PERFSUITE_RUN_DIR`; export PERFSUITE_RUN_DIR
-	export CURRENT_TEST_DIR="$PERFSUITE_RUN_DIR/$TEST_NAME"
-	export MAKE_TARGET_DIR="$CURRENT_TEST_DIR/examples"
-	export LOGS_DIR="$CURRENT_TEST_DIR/logs"
-	export HEADER_TAR_DIR="$CURRENT_TEST_DIR/header_tar"
-	test -d "$CURRENT_TEST_DIR" || mkdir -p "$CURRENT_TEST_DIR"
-	test -d "$LOGS_DIR" || mkdir -p "$LOGS_DIR"
-else
-	# when $PERFSUITE_RUN_DIR is not set, logs will be placed here
-	export CURRENT_TEST_DIR="."
-	export LOGS_DIR="."
-	export HEADER_TAR_DIR="./header_tar"
+_PERFTEST_TMP_DIR=""
+_perftest_cleanup()
+{
+	if [ -n "$_PERFTEST_TMP_DIR" ] && [ "${PERFTEST_KEEP_LOGS:-}" != "y" ]; then
+		rm -rf "$_PERFTEST_TMP_DIR"
+	fi
+}
+if [ -z "$PERFSUITE_RUN_DIR" ]; then
+	_PERFTEST_TMP_DIR=$(mktemp -d "${TMPDIR:-/tmp}/perf_test_${TEST_NAME}.XXXXXX") || exit 2
+	PERFSUITE_RUN_DIR="$_PERFTEST_TMP_DIR"
+	_perftest_signal_cleanup()
+	{
+		local sig="$1"
+
+		trap - EXIT INT TERM
+		_perftest_cleanup
+		kill -s "$sig" "$$"
+	}
+	trap '_perftest_cleanup' EXIT
+	trap '_perftest_signal_cleanup INT' INT
+	trap '_perftest_signal_cleanup TERM' TERM
 fi
+# when $PERFSUITE_RUN_DIR is set to something, all the logs and temp files will be placed there
+# --> the $PERFSUITE_RUN_DIR/perf_something/examples and $PERFSUITE_RUN_DIR/perf_something/logs
+#     dirs will be used for that
+PERFSUITE_RUN_DIR=$(readlink -f "$PERFSUITE_RUN_DIR")
+export PERFSUITE_RUN_DIR
+export CURRENT_TEST_DIR="$PERFSUITE_RUN_DIR/$TEST_NAME"
+export MAKE_TARGET_DIR="$CURRENT_TEST_DIR/examples"
+export LOGS_DIR="$CURRENT_TEST_DIR/logs"
+export HEADER_TAR_DIR="$CURRENT_TEST_DIR/header_tar"
+test -d "$CURRENT_TEST_DIR" || mkdir -p "$CURRENT_TEST_DIR"
+test -d "$LOGS_DIR" || mkdir -p "$LOGS_DIR"
 
 
 #### test parametrization
-- 
2.56.1.915.g69d5ec7298-goog

