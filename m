Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584891;
	b=PGJxxfTcCj4IPPd0y5gPC046s9hl1vwVaNYeoDXJXXyGmA/3aQUXk3edvu79Zfoo6+Al
	 suImm6lmSdxhHt0GvKcdrpEnRkfWRCrDZokZIH5ZjW9t+qhT7PbruZ9W5JvrrtDvjTzby
	 we75p4sZQhoy1iC9ktTB5qfjCXnjfjTE3FmzQSQzpHlv+qZKJiN01ENb8Bh93yT+kXnCN
	 qSTYUZww/z/AzC+AB2LrS+hNtcV8uJrFg5VxBtS3DoA2ybBT+jOO3nQkJ6iQz0CKyH2r9
	 w+85W9yg72yD8FpUwipQ8Jq6abN2QRZLmI76vhlt/AXInzUn+BHK1UP/P75MPZCI99Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jtIhJrPiyvLjrKPIYL8YUif3LKIHXWnO66nfRlQvviE=;
	b=wTEJHAekfTghDubHmMTaQewixCRTomxhTK/P3QRsR+Bg80sUA3yXkXQ9r0b8XHQcuehY
	 rqsRx1l03WOelgYdcArrXX0Le6bZ8w47/N4K/+vwxAJMzu7jRSfYu6j/CQa/p2hykXL5y
	 pBzmHw8fdGd8y3BwYoU/uai/uzgkn6TwNzAGcUcCuM3goQiCIAhTZytI10m804DuUjypb
	 qS5g1qkEJLWyPYju0s0koewjLL7R3BiNDiZPVyaRaaATa48ZfngXuPD3hVVgfb5MXS92S
	 l1C36CW6ruTbriahY4TbvYmyBfA3VCbYfSOoW/zpqdoltdbHrmuzcm81efSy7K3LKBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JpGFRgpR;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C14606A326
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C14606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JpGFRgpR
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so4473032eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584891; x=1797189691; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jtIhJrPiyvLjrKPIYL8YUif3LKIHXWnO66nfRlQvviE=;
        b=JpGFRgpRBN/3Ae9KOyHET937Mz1nFkPjDb44sJAzgmQ4+a5x4pGjZsfAGzaxhggBWJ
         iLDZX4Gpg4sReIRfDWhYaYcU93X2CFLY7HBK+nj62GuB/xO2CLgB1T1eGduHGgar36jl
         W/jij87h8KpzAMhbUqwZD4doOr8ok0E4ezZK2wIcWjwKsid1jYILy+LGxmnE3adw7NAT
         bU8KvbomcktTmMJonxsif9qVtthMF6PknfwVCixZckwWHNp0I1UP4yo3dRFBgUHwUgob
         GCdTVfRQh/uoCbwq+fkz3lUZKzYsfs6BIFU+eiC5Qz1vFQkPaeY8Lt5OcXOyCYIpOq48
         QwAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584891; x=1797189691;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtIhJrPiyvLjrKPIYL8YUif3LKIHXWnO66nfRlQvviE=;
        b=eh+0uCnTnDshMw2b7daUlb9h8GOA7jiP04eaXrAfatHevJ0M4wilZMM2m1GaY6X2Ev
         0G0SBnmg03u1evhFrOYnPVeYD4V9Q0p2jjk68Lzsz0IYlZKb8zgBNkbY7CoXo4ls/Tvp
         8ym+xR/XAVdcJDEOqajVtXTtCL87h2uLNTW9KZz1D5WbxfXtFKSW/m7Wq7k0ltCVxk1E
         vBNHVur0iDOirdWEiczzjzCKrIGy3h0oQzFZ8DV3SLaVVhZTtgyQ7I6rrnyBZorFVfb9
         vIbVZQ6sMwPM6Yln5pYZwHs0r6FATICCxO0dzR89LKcgtdjZ0m1RzzTFy6UYrwz+08uP
         VHpw==
X-Forwarded-Encrypted: i=1; AL+hErGRG7DZwj5dOmUcEFcuEtitJJOh7v/H4y3+fwLQM+T0jIbgZVnhRPwdY5EGl1OGkqfaMaxCDYtoXk3bpNn7RQ+A@vger.kernel.org
X-Gm-Message-State: AB4q+uFcqBlmZD7RlG5q/8X4IrzRa7+gzHr0gJVNFrReKi0Ka9VFiTtC
	L9TUuLQ/Z4QI6Ve0dU6HH0P+BAdGkAB/a+vkZIn6cgJIkUanvrDh7OgdSeGFSkQG7h+cJSejACQ
	cQu0sIfJiTg==
X-Received: from dybma23.prod.google.com ([2002:a05:7301:1697:b0:386:ce6a:b261])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1a11:b0:386:9ef2:8e01
 with SMTP id 5a478bee46e88-38751e585ddmr7968492eec.0.1796584890362; Sun, 06
 Dec 2026 11:21:30 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:04 -0800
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
Message-ID: <20261206192116.139444-3-irogers@google.com>
Subject: [PATCH 02/13] perf test: Fix relative path for 'stderr-allowlist.txt'
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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

