Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612326;
	b=dQZF45btRRvxEVylOkZCWBa2Daho6RhdHqbqkrZvVnKXqY6lcnZNpWL/DyoixqJpmH4L
	 Q6r6C2GnsVWqftPLsKx9ZtwfuvE36+qoDRcU5WVE2tEvnpahnLLkPjrMnpB6aT7ytXEYt
	 6cnENdcDXNw35gxjbA2piIH18f7sIGV5/JzIs7KPFBgx752l+/LIYQJ0KtUcjLYLG9512
	 fnQUTK3QAMJHJJr23xBA2s/u0chWnogPSTrPtXCXv8+EcAvd494TOYEHSJGseJ+GsLQJp
	 Cli43nVAjgJz6z12mZxA78s9OhO0xQYlw6lXnqtKghLn406a+qyHy4SV69MbUPUqd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jtIhJrPiyvLjrKPIYL8YUif3LKIHXWnO66nfRlQvviE=;
	b=nLoMFitLthSU45rmdythNyZucDsjZ/OvvOFOhuEp0TIBI9DWSJyPcyMRIA6TSbmzSOha
	 HjmNw/V4TYqSwwtwRt6s69VC47GqkpO+NNb/NyjJjMhPb/7XY8H40k6b8vmNkchOQGs6k
	 IJ4iEXDIUqwHploFPx0yq6q1wgzrJgobv1zZ0I00i+uwu3TrVonPmgqw66BjhnStQM/yr
	 lHs1H22uqx04TL+LaiRyobZViqfYFKw1fAokmvSAGCfEvgT/jzX7bbxRAvk7mOJlpftpB
	 Y37hO1XZrTs92lyT7Hd6h4WTEp/E5oGdp7rRulTug7RVR9LCgA5G4UP2UO3X1Hzwh+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oUNTJ/Vq";
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA13606A322
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA13606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oUNTJ/Vq
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso36525935ad.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612325; x=1797217125; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jtIhJrPiyvLjrKPIYL8YUif3LKIHXWnO66nfRlQvviE=;
        b=oUNTJ/Vqbze/8CC/4u3xEM3+rlmZ6vKOla7kZrJmztIpsWhihiUGpjG0qWeCpIBAWS
         HzMmCQ1uT0rJT6LFGViGVAwCbPxCAtHgT/WXy4M9pWS9m8yxIXZav4ktM93hU1cnjbSk
         IYfYXPpePHmB1uE7oUaCLgiAOan6TobJVwaxt5KTYjNpb96uH+7zvKtHQTXEk7SlXS63
         uJVn47FVseUSq10ApevZEYPAJKiVmZuIwta9fybufN4vnRLnMON/QWnU4T6mIk1hvDqg
         1mrh8FoR7atTib6nNJI4swjaNoyreX0yDH6nu9NwABSGKsxwo9eYxHbR0UQZARZ0csuA
         C9ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612325; x=1797217125;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtIhJrPiyvLjrKPIYL8YUif3LKIHXWnO66nfRlQvviE=;
        b=DGHJd9QiNfyriiykH0zcO0q/p4f6GNKIm9QU4DG8zZFYLCaCl199ZlJ4xO0+QTrf9p
         ZclHby9mW/GU5mQwqAFiVfbIxrPrW6Qti94fNbmF7x68PV8fJngn3WxGncEvefkyT/fJ
         wU1VEq+sJ5JFDOlgIcDjD0c6VyVL8tYtwG7pjd17ozcXwpW/f0dVOjfegWFyac1mzcYi
         LjsylRgAYHSLrftvod0Y3FRK5qRE2yjQIwfOcllL62xJMu+xI4Rk8GGmgCgw+KjDG7C3
         FZRYmEtzL5Bm+Ao5HgBWfwp6LvYWIj3SNOVkLbT8/kef093mBLDZtblYkuOJTlw93zuT
         hi9A==
X-Forwarded-Encrypted: i=1; AL+hErFSKwumlo7zFcbE8KbaZDkjNKkXrvpIOO0WLeXYwNB8BehJmqUTIEEebqC9iS6Y82QiQBi3RTp4FR/BJr2JHFes@vger.kernel.org
X-Gm-Message-State: AB4q+uEtpqbNTqzhlM0hL79ID08lT51/Viunk9I7svz2cUJz1tOm8DBC
	khMuZlqfuoVjuD/rAwhpBgZ0gK0UY+EpWoVBipIdAyWsat20YEzL1xlqQxrm7peXkEQrokhCGdw
	pHpEk0ncViw==
X-Received: from plpd6.prod.google.com ([2002:a17:903:1b66:b0:2f0:6688:a0ac])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:aa07:b0:2ee:1f51:32ea
 with SMTP id d9443c01a7336-2f1ba16b224mr61870495ad.25.1796612324510; Sun, 06
 Dec 2026 18:58:44 -0800 (PST)
Date: Sun,  6 Dec 2026 18:57:58 -0800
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
Message-ID: <20261207025812.925633-3-irogers@google.com>
Subject: [PATCH v2 02/16] perf test: Fix relative path for 'stderr-allowlist.txt'
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jakub Brnak <jbrnak@redhat.com>

The test scripts for 'perf report' profiles were failing to locate
the 'stderr-allowlist.txt' file when not executed with the test
subdirectory as the current working directory.

The path was specified simply as "stderr-allowlist.txt", which relies on
the current working directory when the script runs.

Update the path to use the directory variable '$DIR_PATH' (which points
to the directory of the test script), ensuring the correct file is found
regardless of the current working directory.

Fixes: 241f21be7d0f ("perf test perftool_testsuite: Use absolute paths")
Signed-off-by: Jakub Brnak <jbrnak@redhat.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/base_report/test_basic.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/base_report/test_basic.sh b/tools/perf/tests/shell/base_report/test_basic.sh
index b7f9330c5a14..64031f170d2e 100755
--- a/tools/perf/tests/shell/base_report/test_basic.sh
+++ b/tools/perf/tests/shell/base_report/test_basic.sh
@@ -240,7 +240,7 @@ PERF_EXIT_CODE=$?
 	"# Overhead   Latency  Command" < $LOGS_DIR/latency_default.log
 CHECK_EXIT_CODE=$?
 "$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"stderr-allowlist.txt" < $LOGS_DIR/latency_default.err
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/latency_default.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "default report for latency profile"
@@ -255,7 +255,7 @@ PERF_EXIT_CODE=$?
 	"#  Latency  Overhead  Command" < $LOGS_DIR/latency_latency.log
 CHECK_EXIT_CODE=$?
 "$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"stderr-allowlist.txt" < $LOGS_DIR/latency_latency.err
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/latency_latency.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "latency report for latency profile"
@@ -271,7 +271,7 @@ PERF_EXIT_CODE=$?
 	< $LOGS_DIR/parallelism_hierarchy.log
 CHECK_EXIT_CODE=$?
 "$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"stderr-allowlist.txt" < $LOGS_DIR/parallelism_hierarchy.err
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/parallelism_hierarchy.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "parallelism histogram"
-- 
2.56.1.915.g69d5ec7298-goog

