Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583711;
	b=a+eJlELYwq9OYSaZPUmqfh/y0uR6IZ6g3JpgZDYz60CYtUlpT9CKOhwY2aSw+yMJgmhb
	 ORTTmpG0sikwYOM58gT3OPdLajQjDRLslbaW+IzfCZb3iT5ii6woow5NpwdRL/o0pKgRT
	 42tKjvMHt+Cdsre5K8OcjL0+m6BjxXy3QbF8Ff9I+zw5ZQMb4qRbwZqg35BaQGmu7xKnC
	 Rry/uQSU5foO5Vx9aeEIB1jmsXtqsyvedl267U8ABwfMXBbKR/gj1wto/EnFdJttWJWnq
	 FHDX5BIxjOPJdRhvHLa50CxOYGp1B/MwyrnLPV6bb+v4i+OteUGWq4zHZTxfMf08SJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3cWLGH9Q32QTW982n7c9m2Redj0dYzZZI8iGLZ9bQzs=;
	b=SIdAFx7KSWRgy2JntFb0RfOANuFiHR4fZfWybMVPkyJmrqSkGTEV8+4aL9wqTUK4IaUs
	 Os6xyh/E0abWz0Z52kZ8sUzZ1qOFEHP+2EsqUaL/B+hWe70WiyQUiUALjliqJsZuYKvTe
	 g4L1v8GiGKn5iZ9ypwUEPQLM6+K2vyoslY3ULaOQ+jSd4vKZmfe9k6byu9leQ99BmUTKP
	 4iJDeIrT0u4rmbio2uz1gEG8GMXzlpN5w6M9EoJmtY5BJ0WHADLW9vI6HD40hpXVP3oqw
	 SjOI34x4Tw6WOX8UsezGCEY5f4o8aVs0wK5Zwb46lh7jEVcaltkkEBM1iNyzw3vxAbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Navnk0s8;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774C5606A321
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774C5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Navnk0s8
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387504b29bfso8130141eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583710; x=1797188510; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cWLGH9Q32QTW982n7c9m2Redj0dYzZZI8iGLZ9bQzs=;
        b=Navnk0s84Dx1q6DnFj7z1qP6ywOKALLRGR3g/VGOR/Ht6L79+t4WWDc5ylfdAf1Ac+
         t8pHwRpHXfnPB+qG9JIErKav1vaC5ceAOPxRBDh/bYWiWe6NBc0VfJRmpByv8NitNnie
         HJvafdK5QK5cC1Sx8LA7869kmvNPx+9wGwrc5n4P5syQEfCG3vRSYTJ0oyRJUjn/jnWD
         2cJrPjdvtXBqpSrdu4RsV4aaia6Qrzq5AciPImjyHIJrbgBW6j1yFmfJccO7WdEj+vtf
         6fBIsA97j1jC8N3toxIBaFsROubVWfMujxPdgg8xtHCpUwjYsFvbjg76sqJg9FZqG24K
         EemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583710; x=1797188510;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3cWLGH9Q32QTW982n7c9m2Redj0dYzZZI8iGLZ9bQzs=;
        b=JP7v8DM8v0RBW1oFpMtrRKXi1WT/tx64oBGotGc9ZEs+EKGYOzwk+iCAHM33bf0VxK
         dLJJ6KBRcniLXhup6yFXjEcJeviybj/V4w5JDO0j57VMl6LYIWnSL4nUoArmxOjL5GYk
         Z062269BFrJhJFn3a5ounnfUF/2b/99PgUq+l5USNYW7wmGOEvJH/atP15nAH7w9TXNR
         +5NEZUigOSL83n2s0jzmWtYMuCT93WxwUPutE3kuuCU7lBYmdbh2oKMlxNxT9Lq7BBz7
         gxATqq/nZ6Q2m4ExPXxFS2hWDMw4cn55jMmyH5IyFf39+zgB8eaTUst157fJBPDfHH3D
         SXiA==
X-Forwarded-Encrypted: i=1; AL+hErGCTsx5uykUi2ldYXe7AHdtrzd6YEY1UYkrNne8TMGbxoW7kk6EkcyUotM0yFhtg1xvA15WMzKMbkvd2eqhsiAF@vger.kernel.org
X-Gm-Message-State: AB4q+uFvNUFPXKx+q5W1Jm10klMe6ch8W/Ql6TsxwG3E0vgFzN0CpFtC
	jg8pSfu6Iy29C/QC5Gyn36vxgyZB94UrnylKB0yB6nSIYHA/PWXyhMDssGFjQm3KLKQFhNO8Dvc
	yPQvUQRBpPA==
X-Received: from dycmb8-n2.prod.google.com ([2002:a05:693c:20c8:20b0:387:717e:6b6f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6f88:b0:385:cf42:9b9b
 with SMTP id 5a478bee46e88-387520dbabamr9626785eec.8.1796583709328; Sun, 06
 Dec 2026 11:01:49 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:52 -0800
In-Reply-To: <20261206190053.3584-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206190053.3584-12-irogers@google.com>
Subject: [PATCH v12 11/12] perf test symbols: Add session allocation wrapper
 and lock contention tests
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add test_session_alloc_shrink() to tools/perf/tests/symbols.c covering:
- machine__session() and dso__session() resolution.
- perf_session__malloc(), zalloc(), calloc(), realloc(), and strdup().
- perf_session__shrink() eviction of unreferenced DSOs.
- Multithreaded contention between unlocked perf_session__shrink() and a
  worker thread exercising dso__find_binary_type() and
  dso__named_symbols() (acquiring dso__data_open_lock and dso__lock()).
- perf_session__e_machine() -> threads__for_each_thread() multithreaded
  shard lookup without self-deadlock.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/symbols.c | 164 +++++++++++++++++++++++++++++++++++++
 1 file changed, 164 insertions(+)

diff --git a/tools/perf/tests/symbols.c b/tools/perf/tests/symbols.c
index 674d08fb7af9..9ed51b318097 100644
--- a/tools/perf/tests/symbols.c
+++ b/tools/perf/tests/symbols.c
@@ -8,6 +8,8 @@
 #include <errno.h>
 #include <inttypes.h>
 #include <limits.h>
+#include <pthread.h>
+#include <stdatomic.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdio.h>
@@ -19,6 +21,7 @@
 #include "dso.h"
 #include "env.h"
 #include "machine.h"
+#include "session.h"
 #include "srcline.h"
 #include "thread.h"
 #include "symbol.h"
@@ -320,6 +323,163 @@ static int test_dsos_shrink(void)
 	return ret;
 }
 
+struct shrink_lock_race_args {
+	struct dso *dso;
+	atomic_bool stop;
+};
+
+static void *shrink_lock_race_worker(void *arg)
+{
+	struct shrink_lock_race_args *args = arg;
+
+	while (!atomic_load_explicit(&args->stop, memory_order_relaxed)) {
+		mutex_lock(dso__lock(args->dso));
+		RC_CHK_ACCESS(args->dso)->bintype_searched = 0;
+		mutex_unlock(dso__lock(args->dso));
+		dso__find_binary_type(args->dso);
+		(void)dso__named_symbols(args->dso);
+	}
+
+	return NULL;
+}
+
+static int test_session_alloc_shrink(void)
+{
+	struct perf_session *session = zalloc(sizeof(*session));
+	struct dso *dso;
+	struct thread *th;
+	pid_t pid = getpid();
+	char *p1 = NULL, *p2 = NULL, *p3 = NULL, *s = NULL, *tmp;
+	int ret = TEST_FAIL;
+
+	if (!session)
+		return TEST_FAIL;
+
+	perf_env__init(&session->header.env);
+	if (machines__init(&session->machines, session))
+		goto out;
+	session->machines.host.env = &session->header.env;
+	if (machine__session(&session->machines.host) != session) {
+		pr_debug("machine__session did not return owning session!\n");
+		goto out;
+	}
+
+	dso = machine__findnew_dso(&session->machines.host, "/tmp/perf_test_session_dso");
+	if (!dso)
+		goto out;
+	if (dso__session(dso) != session) {
+		pr_debug("dso__session did not return owning session!\n");
+		dso__put(dso);
+		goto out;
+	}
+	dso__put(dso);
+
+	p1 = perf_session__malloc(session, 64);
+	p2 = perf_session__zalloc(session, 64);
+	p3 = perf_session__calloc(session, 4, 16);
+	s = perf_session__strdup(session, "perf_session_alloc_test");
+	if (!p1 || !p2 || !p3 || !s || strcmp(s, "perf_session_alloc_test") != 0) {
+		pr_debug("perf_session allocation wrappers failed!\n");
+		goto out;
+	}
+
+	tmp = perf_session__realloc(session, p1, 128);
+	if (!tmp) {
+		pr_debug("perf_session__realloc failed!\n");
+		goto out;
+	}
+	p1 = tmp;
+
+	if (perf_session__shrink(session) == 0) {
+		pr_debug("perf_session__shrink failed to evict unreferenced DSO!\n");
+		goto out;
+	}
+	down_read(&session->machines.host.dsos.lock);
+	if (session->machines.host.dsos.cnt != 0) {
+		up_read(&session->machines.host.dsos.lock);
+		pr_debug("perf_session__shrink failed to evict unreferenced DSO!\n");
+		goto out;
+	}
+	up_read(&session->machines.host.dsos.lock);
+
+	/*
+	 * Stress concurrent unlocked perf_session__shrink() (acquiring
+	 * dsos->lock and trylocking dso__data_open_lock and dso__lock())
+	 * against a worker thread acquiring dso__data_open_lock and
+	 * dso__lock() via dso__find_binary_type() and dso__named_symbols().
+	 */
+	dso = machine__findnew_dso(&session->machines.host, "/tmp/perf_test_contended_dso");
+	if (!dso)
+		goto out;
+	{
+		bool was_singlethreaded = perf_singlethreaded;
+		struct shrink_lock_race_args race_args = {
+			.dso = dso,
+			.stop = false,
+		};
+		pthread_t worker;
+
+		perf_set_multithreaded();
+		if (pthread_create(&worker, NULL, shrink_lock_race_worker, &race_args) != 0) {
+			if (was_singlethreaded)
+				perf_set_singlethreaded();
+			dso__put(dso);
+			goto out;
+		}
+		for (int i = 0; i < 200; i++) {
+			struct dso *evict = machine__findnew_dso(&session->machines.host,
+								 "/tmp/perf_test_evict_dso");
+
+			dso__put(evict);
+			perf_session__shrink(session);
+		}
+		atomic_store_explicit(&race_args.stop, true, memory_order_relaxed);
+		pthread_join(worker, NULL);
+		if (was_singlethreaded)
+			perf_set_singlethreaded();
+	}
+	dso__put(dso);
+	perf_session__shrink(session);
+
+	/*
+	 * Verify perf_session__e_machine() -> threads__for_each_thread() does
+	 * not self-deadlock on table->lock when a non-leader thread looks up or
+	 * creates its leader thread in the same shard.
+	 */
+	{
+		bool was_singlethreaded = perf_singlethreaded;
+		uint16_t e_machine;
+
+		perf_set_multithreaded();
+		th = machine__findnew_thread(&session->machines.host, pid,
+					     pid + THREADS__TABLE_SIZE);
+		if (!th) {
+			if (was_singlethreaded)
+				perf_set_singlethreaded();
+			goto out;
+		}
+		thread__put(th);
+		e_machine = perf_session__e_machine(session, NULL);
+		if (was_singlethreaded)
+			perf_set_singlethreaded();
+		if (e_machine == EM_NONE) {
+			pr_debug("perf_session__e_machine failed!\n");
+			goto out;
+		}
+	}
+
+	ret = TEST_OK;
+out:
+	free(p1);
+	free(p2);
+	free(p3);
+	free(s);
+	machines__exit(&session->machines);
+	perf_env__exit(&session->header.env);
+	free(session);
+	return ret;
+}
+
 struct shrink_reload_find_args {
 	struct symbol *kept;
 	u64 first_start;
@@ -947,6 +1107,10 @@ static int test__symbols(struct test_suite *test __maybe_unused, int subtest __m
 	if (ret != TEST_OK)
 		return ret;
 
+	ret = test_session_alloc_shrink();
+	if (ret != TEST_OK)
+		return ret;
+
 	ret = init_test_info(&ti);
 	if (ret != TEST_OK)
 		return ret;
-- 
2.56.1.915.g69d5ec7298-goog

