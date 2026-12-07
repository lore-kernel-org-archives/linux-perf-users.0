Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612353;
	b=Ye1m2TM4DJ7Oce8nf+w8w0w/qYs4Yq5FSU2MzgSc48zRrwMhK1YJ1L5bzDhMmCluvfpI
	 PfkSwOM7dCnmhsXZ1Rn+Si+WvKznJPQKnC0f8LF6cu77eBTAaGiJ8eHEVFeCvM3idgw98
	 8Nh21H/LKvmDyUZ6Bmv6EL7Pmp+5rUYs093k4Sd7z12caYS/9yx/oevj1s3ixDR8d0Fiu
	 7u072EwznKyvShk6OF0Abjn0iA+tYofMUma8/AE9hx5tXZEr0RwMfxcVnnPWj6atlauJE
	 x6mRoEzV83Fsjcd8Fxa48AA6cqClGuT7VRANw4kA6YuaWcS8KVOF+Zu1vn9WBbfglnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=V2/HxWzBxS64c0Y14aCWedPf6o3PSzW2OXtQaciTsHo=;
	b=4s/50afX1MxSe9KV7+Pes97Mnyk2EZb1okBN4QvuQfb/zRq5PnRIytIdBG6/Q/EkycoQ
	 sDsMGv0Tp73sih71i0DCBEHXD2YHygDJ+yxZK5xKUlZvOK26+uHR5cuNq/o0259qsqjP8
	 jPaqdhgKpk0T9pxkD/LEmXWTocc8P9Jwq6Ulyk9KiZFgEQWEMskJmZ3Y8y0Bxu6+fn0Wj
	 iWnzfrKowarLtdmjSLsbxLThsV/eCprYxxCrvduAePw++Wfc3OT6eKjMf/Hf6ngX1oury
	 cVXMplry/1UwmF0kB09h9nXXH95H4DJ3HfiCGvOFZ0WWG22cm/Tuiu0wFY+252iiScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Qj/pZjDR";
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5256606A321
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5256606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qj/pZjDR
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5fa8e99so8859569c88.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612352; x=1797217152; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2/HxWzBxS64c0Y14aCWedPf6o3PSzW2OXtQaciTsHo=;
        b=Qj/pZjDRdD/h5abjHoKmSFe+E13H9+0fAIyAuCJ8+ubGsf+dcpF4v9VTKN7aWOgDNn
         AcseG1o2mu8K5+GfPccQk1D3irWpniLPCc6/Q4nk61my/7P8NAu3pxZOVG63/gQ+b4qN
         5cEvkvbhr/kXi6qzqaieTVUtE+HVkwc9vYb1Yw9uV/bFnTIqMI4L5w6OueTG1ID7Ac7T
         Pi1PCBE8T6DyqFztKCE6vhNoODrgZX8H5Aiql0ma+pezNHCUhJI0QEs8mV0fIAJGUT4R
         SVOa3KY6mk/mOHWbKgx9Nyu7zAgnz+Ijw+QiLVSSIrMKGR0KnfwboC1CKmiaYZSXKtzg
         Hk+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612352; x=1797217152;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V2/HxWzBxS64c0Y14aCWedPf6o3PSzW2OXtQaciTsHo=;
        b=OkVUOXha8WmaklHqiyWSgjwZHtWEJ+DV2HmoBkKYiy7IGsIoaNR2HiOrmyWlHHtDwJ
         O1Tug9eGfn6J2AWm5AhJPV4Hcit7huYtdVKibaPlD6PLtpQ/wdeNiUtABjweCN6DN3j4
         8w+3pRNuDVah3K3ITs8YFRsx53II1CUmtZWg3D1SiJWqqI4NOUu69fjsvloM826xrGcU
         yLl/Rf6H6JuMOvNXTpDDHCmv1VLb2b8DfAJGE7fP1aCRB3fYT8aF64Nsggt+c+YcR3I2
         lHGHn+V0qrbm8447eEYffrU9uYN477eGB0OHM6XR1qrDrpsWooCICb0I9i72rYd3mnZI
         ep9Q==
X-Forwarded-Encrypted: i=1; AL+hErE9l003LnHB3A4S3dlsejci/FCPKVqSk0dqtm1mnzwMHI1QT+ba7wN+jEF8VshvA4GSdMwc9+Q8GtOogqMAC6Hk@vger.kernel.org
X-Gm-Message-State: APuU4Z8PhieCnz7+WwkD7QzhMzhaqIf4Zo3t9/aB6SVT2JeK4shW31J9
	EFGf5tWcDJUqx8J6TQKqGJ0q2n2khLtO3tR/w9NzQWPrRUnKV5Ky6KkIFncuYygnzvk2/1sJcGY
	UN5WDgDkCGw==
X-Received: from dleb8-n1.prod.google.com ([2002:a05:701b:4248:10b0:1b2:48fb:f4d0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b191:20b0:1b3:b8a2:825d
 with SMTP id a92af1059eb24-1b5d705bd90mr9677002c88.3.1796612351725; Sun, 06
 Dec 2026 18:59:11 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:05 -0800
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
Message-ID: <20261207025812.925633-10-irogers@google.com>
Subject: [PATCH v2 09/16] perf test: Track needs_mlock per test case
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Currently needs_mlock is only stored on struct test_suite, whereas
exclusive is tracked per struct test_case. Once shell subdirectories are
grouped into multi-case test suites, ORing per-script needs_mlock onto
test_suite->needs_mlock would discard (no_mlock) waivers on sibling
scripts in the same subdirectory, falsely reporting them as (mlock) in
'perf test requisites' and serializing them on mlock_budget->lock in
unprivileged parallel runs.

Add bool needs_mlock to struct test_case (fitting in existing padding)
and add a test_needs_mlock() helper that honors either the suite-level
flag (preserving existing C suites) or the per-case flag. Update
requisites__fprintf(), start_test(), perf_test__count_mlock_budget(),
and append_script() to use per-test-case needs_mlock.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/builtin-test.c  | 57 ++++++++++++++++++++------------
 tools/perf/tests/tests-scripts.c |  2 +-
 tools/perf/tests/tests.h         |  8 +++--
 3 files changed, 41 insertions(+), 26 deletions(-)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index 98f2a6bd902b..d5ca6c8a770b 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -325,19 +325,46 @@ static const char *test_description(const struct test_suite *t, int test_case)
 	return t->desc;
 }
 
+static test_fnptr test_function(const struct test_suite *t, int test_case)
+{
+	if (test_case <= 0)
+		return t->test_cases[0].run_case;
+
+	return t->test_cases[test_case].run_case;
+}
+
+static bool test_exclusive(const struct test_suite *t, int test_case)
+{
+	if (test_case <= 0)
+		return t->test_cases[0].exclusive;
+
+	return t->test_cases[test_case].exclusive;
+}
+
+static bool test_needs_mlock(const struct test_suite *t, int test_case)
+{
+	if (t->needs_mlock)
+		return true;
+	if (!t->test_cases || test_case < 0)
+		return false;
+
+	return t->test_cases[test_case].needs_mlock;
+}
+
 static void requisites__fprintf(FILE *fp, const struct test_suite *t, int test_case)
 {
-	bool needs_mlock = t->needs_mlock, exclusive;
+	bool needs_mlock, exclusive;
 
 	if (test_case < 0)
 		test_case = test_suite__num_test_cases(t) == 1 ? 0 : -1;
 
 	if (test_case >= 0) {
-		exclusive = t->test_cases[test_case].exclusive;
+		exclusive = test_exclusive(t, test_case);
 		/* The catch-all implies every other requisite. */
-		needs_mlock = needs_mlock || exclusive;
+		needs_mlock = test_needs_mlock(t, test_case) || exclusive;
 	} else {
 		exclusive = false;
+		needs_mlock = t->needs_mlock;
 	}
 
 	if (!exclusive && !needs_mlock)
@@ -349,22 +376,6 @@ static void requisites__fprintf(FILE *fp, const struct test_suite *t, int test_c
 	fprintf(fp, "mlock)");
 }
 
-static test_fnptr test_function(const struct test_suite *t, int test_case)
-{
-	if (test_case <= 0)
-		return t->test_cases[0].run_case;
-
-	return t->test_cases[test_case].run_case;
-}
-
-static bool test_exclusive(const struct test_suite *t, int test_case)
-{
-	if (test_case <= 0)
-		return t->test_cases[0].exclusive;
-
-	return t->test_cases[test_case].exclusive;
-}
-
 static bool perf_test__matches(const char *desc, int suite_num, int argc, const char *argv[])
 {
 	int i;
@@ -1657,7 +1668,8 @@ static int start_test(struct test_suite *test, int curr_suite, int curr_test_cas
 		(*child)->process.stdout_to_stderr = 1;
 	}
 	(*child)->process.no_exec_cmd = run_test_child;
-	if (mlock_budget && test->needs_mlock && !sequential && pass == 1 &&
+	if (mlock_budget && test_needs_mlock(test, curr_test_case) &&
+	    !sequential && pass == 1 &&
 	    mlock_budget->next_slot < mlock_budget->nr_slots)
 		(*child)->mlock_time = &mlock_budget->slots[mlock_budget->next_slot++];
 	clock_gettime(CLOCK_MONOTONIC, &(*child)->start_time);
@@ -2282,13 +2294,14 @@ static size_t perf_test__count_mlock_budget(struct test_suite **suites, int argc
 		int curr_test_case;
 		bool suite_matched;
 
-		if (!t->needs_mlock || intlist__find(skiplist, curr_suite + 1))
+		if (intlist__find(skiplist, curr_suite + 1))
 			continue;
 
 		suite_matched = perf_test__matches(test_description(t, /*test_case=*/-1),
 						   curr_suite, argc, argv);
 		test_suite__for_each_test_case(t, curr_test_case) {
-			if (test_exclusive(t, curr_test_case))
+			if (!test_needs_mlock(t, curr_test_case) ||
+			    test_exclusive(t, curr_test_case))
 				continue;
 
 			if (suite_matched ||
diff --git a/tools/perf/tests/tests-scripts.c b/tools/perf/tests/tests-scripts.c
index a86b5289f09b..f28a50db32d4 100644
--- a/tools/perf/tests/tests-scripts.c
+++ b/tools/perf/tests/tests-scripts.c
@@ -281,6 +281,7 @@ static void append_script(int dir_fd, const char *name, char *desc,
 	tests[0].name = strdup_check(name);
 	shell_test__requisites(desc, &exclusive, &needs_mlock);
 	tests[0].exclusive = exclusive;
+	tests[0].needs_mlock = needs_mlock;
 	tests[0].desc = strdup_check(desc);
 	tests[0].run_case = shell_test__run;
 	test_suite = zalloc(sizeof(*test_suite));
@@ -292,7 +293,6 @@ static void append_script(int dir_fd, const char *name, char *desc,
 	test_suite->desc = desc;
 	test_suite->test_cases = tests;
 	test_suite->priv = strdup_check(filename);
-	test_suite->needs_mlock = needs_mlock;
 	/* Realloc is good enough, though we could realloc by chunks, not that
 	 * anyone will ever measure performance here */
 	result_tmp = realloc(*result, (*result_sz + 1) * sizeof(*result_tmp));
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index c0fb260d3f2f..c8d21fbc47b7 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -39,6 +39,7 @@ struct test_case {
 	const char *skip_reason;
 	test_fnptr run_case;
 	bool exclusive;
+	bool needs_mlock;
 	void *priv;
 };
 
@@ -48,9 +49,10 @@ struct test_suite {
 	void *priv;
 	int (*setup)(struct test_suite *suite);
 	/*
-	 * Set for the suites mapping perf ring buffers, that need room in the
-	 * per user budget set in kernel.perf_event_mlock_kb, see
-	 * shell_test__requisites() for the shell suites.
+	 * Set for suites whose test cases all map perf ring buffers and need
+	 * room in the per user budget set in kernel.perf_event_mlock_kb.
+	 * Individual test cases can also set test_case.needs_mlock, see
+	 * shell_test__requisites() for shell suites.
 	 */
 	bool needs_mlock;
 };
-- 
2.56.1.915.g69d5ec7298-goog

