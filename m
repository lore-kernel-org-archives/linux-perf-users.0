Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612376;
	b=arVvFN/W4ZxHfCDeLQogONy/O0cLtwYKJVrd90N8Hu2GFKN6TPl/jGPEZOG8WqcrHrq9
	 HKKm+qg7qT73krg3HCVkdmsg1iOgsEtjTLUq7a1t3bx8l+qkexVRYLeGxp0fI2Dr15tFP
	 2Bw2AyIRklyOocHyYSETS/DG+rlh6KNAqwiwqLJLgPCgnqW9U2bGGVNvLPEOR/1vQT+hz
	 +26WfchqEyV5J0NArw0kCnAmnpjkX0hTDN8KUtrdy8df+C/YQg19u/c356GDC8aDAQ62s
	 I0zmewwRojJ/6Y9frMQTFkR8imuwDoRZ9Nwvp5DBL9q7dJ59pUZxtr1h9G627IpvRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OfPn+AjQLYdwWxlFC5MYTJyA6x/8iT57m0yQVABXEIE=;
	b=2uY0haW00ZvVpxl7iQ+LNOAg8jbE+RzSfAGhXpxscMIaKBPe/Tpi6B0Cv/QXk8Iem4gn
	 RB5bNnXI70E4cupk3iLz0TD2eIxghFNXVU1d6VQdY5HhHc4NTMweQ0ayApw+Q2IAIFI0U
	 6r5ohlfNB6Ng9BL4wiD6UOlVQkQfmxpFQ9Aa5IpPzAfPgXoPyH/Cak6N3eCiUVxNLJlYs
	 qCH0jZ2c1zHgtIUVjDy0JixNZ/rhbu/Ib5oxdA2+BUP5QBeASDPQuwxQlqcEGXLeeFjq2
	 42IkEvpRZpHdvavipECgovX8v1mjRX/rrHTX44KKSIfr0qDEjBxaQ9ax0BrwBXzECgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LVz3KKq2;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70014606A321
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70014606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LVz3KKq2
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86287b38a31so3762305a34.3
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612375; x=1797217175; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfPn+AjQLYdwWxlFC5MYTJyA6x/8iT57m0yQVABXEIE=;
        b=LVz3KKq22uN9Vu76z8lMDAD6/2+8XM/yrPE1TmUylFPKA85bdpsSxDhtfRoJGBNCAF
         m20XrUfIuNd4kehV80c0DLjEDMT/QBRmgNF+MqgFLhUCFsFMGv7rYJGCXhHifjkCwgSN
         VLftM3sCrsO1ddYlP+tKU7rmxp4Fqa7C+53UA/GiwkZyHb0I8ew5CUl5/lCPYMIWZ8VS
         A/DDAQSOdGd6gki2qAvToqzS9SLpsUujdFWAT5Q8RGSBKvVFYRPLBy1jzqkn4I5o5YSa
         dzwjGBdVS1zora2uffDyi/dCCrqlaE39PxTMgejnLACOic5VfrUXeEfaLkDEJsoZR4G1
         6hfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612375; x=1797217175;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OfPn+AjQLYdwWxlFC5MYTJyA6x/8iT57m0yQVABXEIE=;
        b=iUJc4O7/huCTrRgGIiJnLUNp4greggt0arYpzex8GuLO25lTpjCSk96kSE7+ohozWX
         abnsPx7dUqNShYSU5Cedo83JQcNlNnKMzM3ScGTNPfv58jxwfsEph2p6/BMgIu+c/Qo3
         BgAkqOyFsHUEHLh9SgCB8Sy+BUn4Cz9rKblLM5Fl3dEPLlC3WEdVUBl0lA4qeNVaS0hF
         /rOxUrii6fWtEzGjMrL7dHeIEreR1fT06zqprYgYGjpDtAIylhVT1ai59WgjEVuLlcry
         ui5fHfi6ihfqW3FlAA5q2bUC6hljiwqCKoBQ4B/VKmI9qxs+/gAbIZD7Qnz41w45Xn8G
         iVfw==
X-Forwarded-Encrypted: i=1; AL+hErHqugNks9UJV89Vb4aDV7HcWxrlhY046sJv5VP0r/nZZo38jnNVOOylQa49HlnFTdF/VW/kaaPCssqPC6DLqTV/@vger.kernel.org
X-Gm-Message-State: APuU4Z9aEzwXZyhnKcWd1jjDIw/S/O0cAJuVjLmysclOBJy8JEZiAnnX
	hI+YXLOHbyha3co3bsHxAau/g7NAM1Bjli+Zmjt0sAnWONEkATdoYStntSD2k3knx+s5AHHuz5a
	P4RToUEvwtw==
X-Received: from oikr33-n2.prod.google.com ([2002:a05:6809:2261:20b0:56d:b7b4:fabf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5396:b0:575:39f9:df77
 with SMTP id 5614622812f47-57f20892013mr7201290b6e.55.1796612375279; Sun, 06
 Dec 2026 18:59:35 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:10 -0800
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
Message-ID: <20261207025812.925633-15-irogers@google.com>
Subject: [PATCH v2 14/16] perf test: Check root privileges in base_probe test scripts
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

perftool-testsuite_probe.sh currently skips the base_probe suite when
not run as root via "[ $(id -u) = 0 ] || exit 2".

Add a require_root() helper to common/init.sh and invoke it in each
base_probe test script so every probe test skips cleanly when run
directly by perf test (or standalone) without needing a wrapper driver
or setup script.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../perf/tests/shell/base_probe/test_adding_denylisted.sh | 2 ++
 tools/perf/tests/shell/base_probe/test_adding_kernel.sh   | 2 ++
 tools/perf/tests/shell/base_probe/test_basic.sh           | 2 ++
 tools/perf/tests/shell/base_probe/test_invalid_options.sh | 2 ++
 tools/perf/tests/shell/base_probe/test_line_semantics.sh  | 2 ++
 tools/perf/tests/shell/common/init.sh                     | 8 ++++++++
 6 files changed, 18 insertions(+)

diff --git a/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh b/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
index b73e8ace5f80..28b3284ea22a 100755
--- a/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
+++ b/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
@@ -19,6 +19,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 # skip if not supported
 DENYFUNC_LIST=`head -n 5 /sys/kernel/debug/kprobes/blacklist 2> /dev/null | cut -f2`
 if [ -z "$DENYFUNC_LIST" ]; then
diff --git a/tools/perf/tests/shell/base_probe/test_adding_kernel.sh b/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
index 2b2ea6e83f7d..4d9b640f47f2 100755
--- a/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
+++ b/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
@@ -19,6 +19,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 . "$DIR_PATH/../lib/probe_vfs_getname.sh"
 trap 'cleanup_probe_vfs_getname; _perftest_cleanup' EXIT
 
diff --git a/tools/perf/tests/shell/base_probe/test_basic.sh b/tools/perf/tests/shell/base_probe/test_basic.sh
index 162838ddc974..4b060614f17a 100755
--- a/tools/perf/tests/shell/base_probe/test_basic.sh
+++ b/tools/perf/tests/shell/base_probe/test_basic.sh
@@ -18,6 +18,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 if ! check_kprobes_available; then
 	print_overall_skipped
 	exit 2
diff --git a/tools/perf/tests/shell/base_probe/test_invalid_options.sh b/tools/perf/tests/shell/base_probe/test_invalid_options.sh
index 44a3ae014bfa..2f2d94e6dd4f 100755
--- a/tools/perf/tests/shell/base_probe/test_invalid_options.sh
+++ b/tools/perf/tests/shell/base_probe/test_invalid_options.sh
@@ -18,6 +18,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 if ! check_kprobes_available; then
 	print_overall_skipped
 	exit 2
diff --git a/tools/perf/tests/shell/base_probe/test_line_semantics.sh b/tools/perf/tests/shell/base_probe/test_line_semantics.sh
index 576442d87a44..ffeba693ee50 100755
--- a/tools/perf/tests/shell/base_probe/test_line_semantics.sh
+++ b/tools/perf/tests/shell/base_probe/test_line_semantics.sh
@@ -19,6 +19,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 if ! check_kprobes_available; then
 	print_overall_skipped
 	exit 2
diff --git a/tools/perf/tests/shell/common/init.sh b/tools/perf/tests/shell/common/init.sh
index 0a0b6b4073a1..cd63f1a58869 100644
--- a/tools/perf/tests/shell/common/init.sh
+++ b/tools/perf/tests/shell/common/init.sh
@@ -121,6 +121,14 @@ detect_amd()
 }
 
 # base probe utility
+require_root()
+{
+	if [ "$(id -u)" -ne 0 ]; then
+		print_overall_skipped
+		exit 2
+	fi
+}
+
 check_kprobes_available()
 {
 	test -e /sys/kernel/debug/tracing/kprobe_events
-- 
2.56.1.915.g69d5ec7298-goog

