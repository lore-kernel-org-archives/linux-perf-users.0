Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584917;
	b=l59Kc7+A4JEGJbhy280/WW3Vwcz1Aaj9AotVKDYnvTKGcE5qWIGY+9o79y8LhhdyF2mo
	 YrQa83bpMms5HpFy4hIpiACpFwvz8l126hkrcsdrEW1GS1iFaUFZXfyMl6yIhlg8wYJmz
	 S3tSx+Wm8jTUf8TVLDrSKsbJFt0JqCcbxhCpkKqN2R0dCicnUpQiNokIcaoe86LJaPZM+
	 9JKwhY36qaQl9wWeHvtncaTl5Ng8glwM861/fgjL6AxLDIp7FlLRzzEFAo0vAIG7zKHNi
	 +HevQqzu5ykWI5sZ483pr54zdQUqxbwz8eMZpM17/PVM66eOx4CpnrW/iX6mc7X8IXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=huE9pYWERiT3+0/2Rf3x+vyT4ViW4FXpDaS+rhqv3NA=;
	b=y/Kyg5paz+XkAHS2FELbOaW0VbuNuIg8l+FNOYYcgrj+kaOctucDwMdHrnW8dalzixdW
	 DkU838ulL+QMWaeWZxmfLXZ5uLtjOv+V22sH7phbxTyoKHp2J/LeoAeQEOP6r3/eoAuyJ
	 Ku8nWcKngR/wPYTYHvaJ33yMJKvw8TRRQZHNMCPtnmbsgrAfK9B+YSCKMqFRoNJtcA92e
	 L45tt+dED6fpK7gRFOQH1yFsXCrBHGSpfWRc2ZKTzqBzDx8DBzzUUU185Bxy/2afDK1sS
	 9pgcT30uf/6Q34IH7j02qmFEYM3d7Mx2N6GjB7UdFNRolMql22gdlz8iVebXL31p1uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gRtC0sIX;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEAE606A326
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEAE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gRtC0sIX
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so8785612c88.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584916; x=1797189716; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huE9pYWERiT3+0/2Rf3x+vyT4ViW4FXpDaS+rhqv3NA=;
        b=gRtC0sIXhwMlg5OKHCb0AmJAYPxliWiddLUcpDNMkBIUF/APiSJ/laXR/X3e5VFt2J
         xFNXn0JoYddTzIBOeuxo6VB7lTL5dIzaefyiOie0c3FVEBBU/7IKjSIlO82Nl6RspG/t
         H6YhWis5juqSVvb44SYBgD5lkX58z8kH/quE0AHHhXNRvS/tJ25TgqLBPA3ITJO4+5hB
         0C2A9i1WMDB0mn587uLEt1mAl2c6TfAKNN9lU2VEFBpPJq4Rxua6gVYXmOAkD7c8tLpn
         E0x9Xl086ts8obiJl5sZD8xVi1wlvJyAoY3ELGO87+Oj8Qva5EZFGySTkRqlxdJS4BNg
         5VmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584916; x=1797189716;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=huE9pYWERiT3+0/2Rf3x+vyT4ViW4FXpDaS+rhqv3NA=;
        b=IhIvYs0P4fF0YGDRQ0E4N6vM0xRdvDq4QgROL8gUEfG9IULvoJ67OS44Gir1Lz58hB
         fjM5kaOVhT6u6cTuxTMkWgfq+1Xiq4ES8Rx8CVqlhbBjQnrhlUe4b00YndUBtJj/8mVK
         LJLHwoRef/pylWmcuCmL9Tx4vXvGCvXKEGDM2902Ak+sc4Twi+Kjt/eU3+DTKTvhaJ1e
         Lax7/sOzgk+8HsHi1DqmQTEScXxZADhBkuqv4a9qUGs+ELIbcb+JvfiI05+FJSKJjkil
         hjklDVGKRP6HLXO8keuUxOzjgad6AB2no+qp+BmPyeKVJ6UVPvx2c+vp4/Dopxyylfbq
         KJ7A==
X-Forwarded-Encrypted: i=1; AL+hErGfnuMBrp6p0GJxKvHKFYpqNNkSsK28kEc4WlyWBZFsyCRGf/md4latXUk2tFwsDwhKNo58Aw8lLKEtWoCt30IA@vger.kernel.org
X-Gm-Message-State: APuU4Z8zbTaz4TCRv+MgTlt7OwBthoSWwqI1LU7G078hCgB8JrM+3u4b
	OeSC9K/yrJ6Hq/6YiQsG9/XRxcl+xMZ0DyO7aRdBrA+onsE3rPxZ0fgr3giJh/nOLvH6BS3o2wA
	5a575uLjdPA==
X-Received: from dlgw17-n2.prod.google.com ([2002:a05:701a:cc91:20b0:196:8199:c26c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2509:b0:1b2:60ab:1e9d
 with SMTP id a92af1059eb24-1b5d711ba7cmr9824243c88.37.1796584915573; Sun, 06
 Dec 2026 11:21:55 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:11 -0800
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
Message-ID: <20261206192116.139444-10-irogers@google.com>
Subject: [PATCH 09/13] perf test: Free dynamically allocated script test
 suites on exit
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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
index c416d21fa235..83ce0fb5e89d 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -2196,23 +2196,30 @@ static int perf_test__config(const char *var, const char *value,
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
@@ -2223,6 +2230,7 @@ static struct test_suite **build_suites(void)
 			int ret = t->setup(t);
 
 			if (ret < 0) {
+				free_script_test_suites(script_suites);
 				errno = -ret;
 				return NULL;
 			}
@@ -2231,8 +2239,13 @@ static struct test_suite **build_suites(void)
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
 
 	for (int pass = 1; pass <= 2; pass++) {
 		for_each_suite(t) {
@@ -2249,6 +2262,7 @@ static struct test_suite **build_suites(void)
 				result[n++] = t;
 		}
 	}
+	free(script_suites);
 	return result;
 #undef for_each_suite
 }
@@ -2419,7 +2433,7 @@ int cmd_test(int argc, const char **argv)
 			return errno ? -errno : -ENOMEM;
 		list_requisites = !strcmp(argv[0], "requisites");
 		ret = perf_test__list(stdout, suites, argc - 1, argv + 1);
-		free(suites);
+		free_suites(suites);
 		return ret;
 	}
 
@@ -2460,7 +2474,7 @@ int cmd_test(int argc, const char **argv)
 	perf_test__setup_mlock_budget(suites, argc, argv, skiplist);
 	ret = __cmd_test(suites, argc, argv, skiplist);
 	perf_test__teardown_mlock_budget();
-	free(suites);
+	free_suites(suites);
 	intlist__delete(skiplist);
 	return ret;
 }
diff --git a/tools/perf/tests/tests-scripts.c b/tools/perf/tests/tests-scripts.c
index 7d2cddbb97fd..3be49d6fb87b 100644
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

