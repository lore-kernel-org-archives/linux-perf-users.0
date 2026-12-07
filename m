Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612390;
	b=CfEbT9cWwuy9iO0v+K61sC4c1B92DkbKKxSeO40s/WgbCz10nf04qPcrUegWIiXP+z2Q
	 5eBK7MOUOkiLKI/lhhVYvc3RgJQ6VLoCLZmnhMWpx98JF3+vKUeN2lRCcnjvSKvBWt1vz
	 kNaNL//0zt6RnpUxPXAWKu2Wwy1oNz6hvVz9Tgl9nzAYXyG+z9nmp2yRdxotDUQ7UIT8l
	 4cVVjwFSCUh7I1EVzii/I7kfttaDclffq88MrgJWCi84M5Z6WPyJjPaWRT14sMZs0pACH
	 vSlVNREHCHBK8XAC6/nRTmPwWSHO5i5R2E5vQ9Jv98zfoHPtmqTU8MU5fMLUHj7m8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=niKMuSZbhTH1u8h+cpCWYpNyholZtQ++Olpfv9HcVws=;
	b=Dt66GHtvlW0yNmwFySb7mXG0vZsalDtjjkI1eXwteeibz+meJ/ZXmsSjVVoTSp4W7psM
	 AlGqabqMDUWAuAHkx2X5Pr4eXGfJ3+K7UG9mm8RpWUKCa+kF3OWs6la3Mhjgzsfcrr5sm
	 dIe63aqcu2UlwF4L9JmYpxKZobFRCqHiKDOpmdEPBfzB1SWeoxQLhgJ/56lNbCSjQzorS
	 RdnKyHdazfMuJ3KW8pNVJnnebZR4da96n1sIGuWeXK7YNoDDhdr6XdBwi5rRn3sMyUoWy
	 /aR4GFaEhJ26YJkGOSicivNYfhyA+YFkj1HRUpzRgwfYRuz4YOCHUYIw/kTom5TTgvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dJ4comWy;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0F5606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dJ4comWy
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f81059so2571554c88.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612389; x=1797217189; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=niKMuSZbhTH1u8h+cpCWYpNyholZtQ++Olpfv9HcVws=;
        b=dJ4comWyBmvtQkZE1eaNcANtz+XehhEcx3T3LCwvR2WMMfMXqnXfI80EgLCOx+oNXX
         D5uV71v7kF2hg/eUBeHX4Nn6SSFKwqZOPymjxqhG+pODVhLVcjbPP827ru+3yKAbxyt6
         yE28h8Z6Tom+ah6kElGIuCrWkT8A3a8gxYYdotMh7QqYh0XdzLAQN4ADGbW6kM//Wx3b
         zEp3+4zr4tdauQKXWrQocxkCz4ZlIKkIa4jcaFkCldCed2pk0MjsxSrSXQbhmOd3YdVG
         j6hsWdNMfUUxyFFA534nHrBEp63UCA3rln+8n+3ReysRvZxF7E5Au3CZHyHOJA4Wejsb
         +gDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612389; x=1797217189;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=niKMuSZbhTH1u8h+cpCWYpNyholZtQ++Olpfv9HcVws=;
        b=GTuYm+VMlT/4Q+9CGoo8UBu7hK82ZxuYurN6mVx005DwLWoEKqSA00F3Czi1PFpm4R
         OERv9gBcLhqfBQmndLwIoQCLKatyQMEyKgfkj5RBDrfFqTJgrYpiXnc2C0xFORckqnr5
         K0gYBUKPZqZyRcP1IJOnhl47momWN+ql0kL1RtXUQIksiMoGd+kg0ZQoGfSIZRSpiadE
         uTodvdq9T2NxAMvrMeXSBHbqlfibXCOrvzRc0m/ICHdwsgP80mpTxvo7TIW3R3RNmwRp
         p3TG4r71cOdUMPE7Df5muKYvPa1uJHhYOg4rmGwwDdjrkTB5Q1GsIqy+kz8EZSN4uulo
         oUjA==
X-Forwarded-Encrypted: i=1; AL+hErEGDETW20zSwmsWPp76HRRY0zUdhrRmIf7hb1EWUT9nVnkY8uUNf23HvziQCcCmzvlbm24D+HwlcLMd/H4ccSSL@vger.kernel.org
X-Gm-Message-State: APuU4Z9TP6kIJPTAX/pYrUrEokWKct4aQY5SsxRrbnLTaDxBYlTZFvzk
	zvsJ1aj4B9sKmqIK93xy+aQLjd8gw+325Uy/TSQQ9pDKEbeRHD8IH9TWYypAu/7yJbcbfH7Bda1
	cwZExTT4yAg==
X-Received: from dlgp34-n1.prod.google.com ([2002:a05:7022:b162:10b0:1b5:b713:6bba])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4346:b0:1b3:beea:eee5
 with SMTP id a92af1059eb24-1b5d705ed11mr7739200c88.1.1796612388491; Sun, 06
 Dec 2026 18:59:48 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:12 -0800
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
Message-ID: <20261207025812.925633-17-irogers@google.com>
Subject: [PATCH v2 16/16] perf test: Remove perftool-testsuite drivers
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

The perf test harness now groups shell test subdirectories into
structured test suites, and all base_probe and base_report scripts are
self-contained with their own temporary run directories, privilege
checks, and sample recording helpers.

Remove the perftool-testsuite_probe.sh and perftool-testsuite_report.sh
wrapper drivers together with the condition skipping base_ directories so
the component test cases are discovered and executed natively by perf
test.

Signed-off-by: Michael Petlan <mpetlan@redhat.com>
Co-developed-by: Veronika Molnarova <vmolnaro@redhat.com>
Signed-off-by: Veronika Molnarova <vmolnaro@redhat.com>
Signed-off-by: Jakub Brnak <jbrnak@redhat.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../tests/shell/perftool-testsuite_probe.sh   | 24 -------------------
 .../tests/shell/perftool-testsuite_report.sh  | 23 ------------------
 tools/perf/tests/tests-scripts.c              |  3 ---
 3 files changed, 50 deletions(-)
 delete mode 100755 tools/perf/tests/shell/perftool-testsuite_probe.sh
 delete mode 100755 tools/perf/tests/shell/perftool-testsuite_report.sh

diff --git a/tools/perf/tests/shell/perftool-testsuite_probe.sh b/tools/perf/tests/shell/perftool-testsuite_probe.sh
deleted file mode 100755
index 3863df16c19b..000000000000
--- a/tools/perf/tests/shell/perftool-testsuite_probe.sh
+++ /dev/null
@@ -1,24 +0,0 @@
-#!/bin/bash
-# perftool-testsuite_probe (exclusive)
-# SPDX-License-Identifier: GPL-2.0
-
-[ "$(id -u)" = 0 ] || exit 2
-test -d "$(dirname "$0")/base_probe" || exit 2
-cd "$(dirname "$0")/base_probe" || exit 2
-status=0
-
-PERFSUITE_RUN_DIR=$(mktemp -d /tmp/"$(basename "$0" .sh)".XXX)
-export PERFSUITE_RUN_DIR
-
-for testcase in setup.sh test_*; do                  # skip setup.sh if not present or not executable
-     test -x "$testcase" || continue
-     ./"$testcase"
-     (( status += $? ))
-done
-
-if ! [ "$PERFTEST_KEEP_LOGS" = "y" ]; then
-	rm -rf "$PERFSUITE_RUN_DIR"
-fi
-
-test $status -ne 0 && exit 1
-exit 0
diff --git a/tools/perf/tests/shell/perftool-testsuite_report.sh b/tools/perf/tests/shell/perftool-testsuite_report.sh
deleted file mode 100755
index a8cf75b4e77e..000000000000
--- a/tools/perf/tests/shell/perftool-testsuite_report.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/bin/bash
-# perftool-testsuite_report (exclusive)
-# SPDX-License-Identifier: GPL-2.0
-
-test -d "$(dirname "$0")/base_report" || exit 2
-cd "$(dirname "$0")/base_report" || exit 2
-status=0
-
-PERFSUITE_RUN_DIR=$(mktemp -d /tmp/"$(basename "$0" .sh)".XXX)
-export PERFSUITE_RUN_DIR
-
-for testcase in setup.sh test_*; do                  # skip setup.sh if not present or not executable
-     test -x "$testcase" || continue
-     ./"$testcase"
-     (( status += $? ))
-done
-
-if ! [ "$PERFTEST_KEEP_LOGS" = "y" ]; then
-	rm -rf "$PERFSUITE_RUN_DIR"
-fi
-
-test $status -ne 0 && exit 1
-exit 0
diff --git a/tools/perf/tests/tests-scripts.c b/tools/perf/tests/tests-scripts.c
index a1f112994234..f53670e2b806 100644
--- a/tools/perf/tests/tests-scripts.c
+++ b/tools/perf/tests/tests-scripts.c
@@ -524,9 +524,6 @@ static void append_suites_in_dir(int dir_fd,
 		if (!is_directory_fd(dir_fd, ent))
 			continue;
 
-		if (strncmp(ent->d_name, "base_", 5) == 0)
-			continue; /* Skip scripts that have a separate driver. */
-
 		/* Scan subdir for test cases */
 		fd = openat(dir_fd, ent->d_name, O_PATH);
 		if (fd < 0)
-- 
2.56.1.915.g69d5ec7298-goog

