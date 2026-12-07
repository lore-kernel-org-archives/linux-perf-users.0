Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612365;
	b=sCnS0UsXYSZtEIwzKvz76OSfl23yVkRt2yVmyt5F7omoKjK16BTcHWmqC8UOYm6mh4zf
	 jYsNv9++bS5+9dtsy3MWA94f9OvFEPPwIhYn9Ajo9ZzGP19Y8Fw9ET9VDC9Gbq2ZYzUkP
	 3AOtd52WytOuAYuuwAc4pItjW9apuefHyCFqnxw9S+yJrj1JwKlq0fHQ+OEUhvNCDK73d
	 3MFtOrny+hk3M4W3BDrfA77rNZCpONHQESoHm1oWA+/yGNUfkxA/rDtE1424Q1BSMmnwT
	 IDIawkVTMnpevYtC3H9FxX/tIRNqFvA4QbiCA0Y8PBAR5lFI3PWqfKy7x3x2QCD/PvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=r/OX18UwsUFANISmQT5yGGYErg+LA4ahkJsqg9emgU4=;
	b=PZqZs7fi80aS8B8KjR2jAXST89UPWIc+Ppqr4Athz05z23QPA5IUtVs8YIVM8AgaBpU1
	 BrCbDeppaOaRXP+B+DwBNDMs1q3zGsWH0LkOTV6lG1NT0fdorCqBAiR/wihg4HDUGALhF
	 z4PvSScD9olvQ77l4JaXaBQnTSdhBP9R45DZtE2KAp2G/GYBwLCu/ZZqaPz7cqyj8BMoW
	 7IR0ggJtQe8LsqI4zT5QPMeoCAywG0f/uR7gJ0Lm6miD18QBcQ0LfdLt0dJiC9DlwH24x
	 sAvlrHtH8ZFItg3P84TA76h/aul/MhiA7ZFhdm/YlenEAFI3IantkAro52mLfoLfwpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OUKQQnKs;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140CD606A330
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140CD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OUKQQnKs
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386df943355so3270563eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612364; x=1797217164; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r/OX18UwsUFANISmQT5yGGYErg+LA4ahkJsqg9emgU4=;
        b=OUKQQnKsW9V0gCWZ1Aiki9y17bV7F5ozFLazbt86GkEK6Iwu3/i4y+KvT5jdEM1jDa
         DaLiGmevSFVQ+g56qQ+Ev+L/VLeM3wLm70WDUWHO4uI2JxRPmpFz7fAdF8rVYwAJYWWj
         YUYQoO5MOflwpa3I+o9GhxDiRzIhfOeA/BNtaHFiepnSQWjF9xwULLHmLjNtTCNfyIA8
         Hreg4ozK7Rws5B29XtPYySeCJI/OosfE87sp0bJIWGgtc6R9m8zFOhWEeLtj9JsWjljy
         AtF7e7J/0GwRIN0RSaBNOFeaRfxZ4wIyJY7aFr610h4KRwivZDxZTp21h2HBQWUeug9P
         9KFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612364; x=1797217164;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/OX18UwsUFANISmQT5yGGYErg+LA4ahkJsqg9emgU4=;
        b=z+rwZqDLvPQahCmEOmQ8E3LLAibqf7UwYULwIuVD8ArPdFBiMLk6UQpElAN/Jv4Wt2
         k3H/ox6XVM84tLt7IBUkB7GRwl8v3RuiB0V74AKhonmH/mRxCVBPqkD9cqKnJuCexYs/
         1sUh+0sEwShGVyjRD7GAZWxDkhLbOwLsDwkxn2uj9nCnutVjtOmUmAJgDVTXe7Anx9HK
         Quv/DdJDZd8kVa7jR/fCF9gp5QjeyC7bdUW0ZDX7H4P7qlCUUlkp6Kw9aFUra3VVHSJi
         AALf5HGk99Qfwf56mOv67TpT1kqHCMqg+qbVCEDC4ewprGpwQ74Mg+BJxT6Wa3LlQdN/
         RupQ==
X-Forwarded-Encrypted: i=1; AL+hErHKvfs31zPcbhxjOnJEZr2EjO50s0sy1WB3CvnDDTvfklLINW714/LFLv3VzMNsw4x2shPLsUdVs1F//c13OEWn@vger.kernel.org
X-Gm-Message-State: APuU4Z9lLNDTto1zoOm4fEub9AKPEVqPX5DneJhL1sUWoeys2H7TysJ4
	LTGlzR3GqCSoKal7yf9e+kvHSAcUsNjlbL1aetveU2e41vBDvcyhxRAKUYTee6iAjjWQRM/gdXV
	FWV2pcPypkw==
X-Received: from dlbur22-n1.prod.google.com ([2002:a05:7022:ea56:10b0:1a7:17d1:fc4a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2412:b0:1b2:6b17:28e6
 with SMTP id a92af1059eb24-1b5d70d7906mr7735178c88.9.1796612363894; Sun, 06
 Dec 2026 18:59:23 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:08 -0800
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
Message-ID: <20261207025812.925633-13-irogers@google.com>
Subject: [PATCH v2 12/16] perf test: Free dynamically allocated script test
 suites on exit
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

build_suites() kept its suites[] array static with a TODO noting it
avoided needing to free dynamically allocated script test suites for
LeakSanitizer.

Now that tests-scripts.c provides free_suite(), export
free_script_test_suite() and free_script_test_suites() to free
dynamically allocated shell test suites cleanly. Drop the static array
workaround in build_suites(), free the temporary script_suites array
once ownership of its elements transfers into the returned array (or
free all script suites on error paths), and free all script suites via
free_suites() before cmd_test() returns.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/builtin-test.c  | 36 ++++++++++++++++++++++----------
 tools/perf/tests/tests-scripts.c | 17 +++++++++++++++
 tools/perf/tests/tests-scripts.h |  2 ++
 3 files changed, 44 insertions(+), 11 deletions(-)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index d084b0e3f1ef..d3f037fdf6a2 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -2244,23 +2244,30 @@ static int perf_test__config(const char *var, const char *value,
 	return 0;
 }
 
+static void free_suites(struct test_suite **suites)
+{
+	if (!suites)
+		return;
+
+	for (size_t i = 0; suites[i]; i++)
+		free_script_test_suite(suites[i]);
+	free(suites);
+}
+
 static struct test_suite **build_suites(void)
 {
-	/*
-	 * TODO: suites is static to avoid needing to clean up the scripts tests
-	 * for leak sanitizer.
-	 */
-	static struct test_suite **suites[] = {
+	struct test_suite **script_suites = create_script_test_suites();
+	struct test_suite **suites[] = {
 		generic_tests,
 		arch_tests,
-		NULL,
+		script_suites,
 	};
 	struct test_suite **result;
 	struct test_suite *t;
 	size_t n = 0, num_suites = 0;
 
-	if (suites[2] == NULL)
-		suites[2] = create_script_test_suites();
+	if (!script_suites)
+		return NULL;
 
 #define for_each_suite(suite)						\
 	for (size_t i = 0, j = 0; i < ARRAY_SIZE(suites); i++, j = 0)	\
@@ -2271,6 +2278,7 @@ static struct test_suite **build_suites(void)
 			int ret = t->setup(t);
 
 			if (ret < 0) {
+				free_script_test_suites(script_suites);
 				errno = -ret;
 				return NULL;
 			}
@@ -2279,8 +2287,13 @@ static struct test_suite **build_suites(void)
 	}
 
 	result = calloc(num_suites + 1, sizeof(struct test_suite *));
-	if (!result)
+	if (!result) {
+		int saved_errno = errno;
+
+		free_script_test_suites(script_suites);
+		errno = saved_errno;
 		return NULL;
+	}
 
 	/*
 	 * Order suites as: purely parallel, mixed (both parallel and
@@ -2304,6 +2317,7 @@ static struct test_suite **build_suites(void)
 				result[n++] = t;
 		}
 	}
+	free(script_suites);
 	return result;
 #undef for_each_suite
 }
@@ -2475,7 +2489,7 @@ int cmd_test(int argc, const char **argv)
 			return errno ? -errno : -ENOMEM;
 		list_requisites = !strcmp(argv[0], "requisites");
 		ret = perf_test__list(stdout, suites, argc - 1, argv + 1);
-		free(suites);
+		free_suites(suites);
 		return ret;
 	}
 
@@ -2516,7 +2530,7 @@ int cmd_test(int argc, const char **argv)
 	perf_test__setup_mlock_budget(suites, argc, argv, skiplist);
 	ret = __cmd_test(suites, argc, argv, skiplist);
 	perf_test__teardown_mlock_budget();
-	free(suites);
+	free_suites(suites);
 	intlist__delete(skiplist);
 	return ret;
 }
diff --git a/tools/perf/tests/tests-scripts.c b/tools/perf/tests/tests-scripts.c
index da9611668d43..a1f112994234 100644
--- a/tools/perf/tests/tests-scripts.c
+++ b/tools/perf/tests/tests-scripts.c
@@ -269,6 +269,23 @@ static int shell_test__run(struct test_suite *test, int subtest)
 	return err == -2 ? TEST_SKIP : TEST_FAIL;
 }
 
+void free_script_test_suite(struct test_suite *suite)
+{
+	if (suite && suite->test_cases &&
+	    suite->test_cases[0].run_case == shell_test__run)
+		free_suite(suite);
+}
+
+void free_script_test_suites(struct test_suite **suites)
+{
+	if (!suites)
+		return;
+
+	for (size_t i = 0; suites[i]; i++)
+		free_suite(suites[i]);
+	free(suites);
+}
+
 /*
  * The requisites are a comma separated list in the parens ending the
  * description line, e.g. "perf stat tests (no_mlock)": "exclusive" is the
diff --git a/tools/perf/tests/tests-scripts.h b/tools/perf/tests/tests-scripts.h
index b553ad26ea17..1f13cf9ef9d1 100644
--- a/tools/perf/tests/tests-scripts.h
+++ b/tools/perf/tests/tests-scripts.h
@@ -5,5 +5,7 @@
 #include "tests.h"
 
 struct test_suite **create_script_test_suites(void);
+void free_script_test_suite(struct test_suite *suite);
+void free_script_test_suites(struct test_suite **suites);
 
 #endif /* TESTS_SCRIPTS_H */
-- 
2.56.1.915.g69d5ec7298-goog

