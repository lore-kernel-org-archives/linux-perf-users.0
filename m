Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272992;
	b=bTiNKxTH6vGaIXd27IyNj8m88c/8wSe1d88V4F0eGnPlgjtMlMCKvyJsS7p62iNHVUUA
	 k4wR/HJ9kk7fjApVBzeT7EMsgmiSmVVbW57V8Va7IMs5dFlaUlfjqPcRFUiRI0t5b8Si0
	 M00JOvO7oKvGen7M4DD3FD8oKYZ+/DPnSNydnxys1IhjJVyrpGLt1a55DU2d9FZh/s9bx
	 p0fRxU7B7V21s60pjpHP6qhpzskA+KJYSwHhQaBUYgy6Uby9Yke6g/Kfl3wG2DGu1CSw2
	 tlalCK6SyvUs/1qqJVlnDFTutbw2AiuwRh3ShQCNCF+jvf7cRjBhd3mW67WYEP/2NeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MpF4fEPBDeo4PyDXBj5nHqp66bOzI049WuIFsMbGhX8=;
	b=wr+DlMkg2VvTyvZnXs3rWoGJArZPQ/j5grGRkJosJaw5S8dzDpu0XVCN5hqdrFMmdBq7
	 GFx2owBeWM05PlaF7dsS/y7j4Aw0bP8mE3nTA/saJXmVSpcyoghe3eE0CeUdjmUCWp1Qy
	 US2Zc10FSRtVKc6pIiHQEG4Oca1ZAyuv1ehix1iZJO6FKQxTumJo1N43NrXbfePaec/Ii
	 apujB+Z11mK/jx9JBiKXjaPHv6WWkIC0qYFXNfXuH4qLCZ+egU+UExIZ/WwXxTOGh8UMb
	 21mK9RTiQE7nAZ6O9hYzlRMB7hdvk1h/mZWRaBX+GZM/JEQx8SnaGsLR4tBtdiK7omw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ovytws1Y;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EBF60A2628
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41EBF60A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ovytws1Y
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f27b91so4329346c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272991; x=1797877791; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpF4fEPBDeo4PyDXBj5nHqp66bOzI049WuIFsMbGhX8=;
        b=Ovytws1Yi53JAo0qc637+G5vjauH6FKmmV1XvxR0m9tUOcpZyuA9kcudAm+wbR6+kt
         wIQY35RCtH/Bdt2cveWqIRUE1xskPoSjIB9DPxfR5UAmwqdmfWgfk2PtDKLCKvJJTPDz
         J5LmlGte5/aj4oAAGlHw6gPA5Likdd0iWnY06EEkszcb9h6Wy7zzjUIR5f8aLSDHO6MN
         1vAFfOaNLrDgybT0rJaLOor3WNPv0fMNu9donUOliXBwXcMYUYbgxiEGTURCc7frjhxK
         mHTSCTYxsG9TlwKDVxSs8SDFJFavw+MHH6W3yZ4rNFxyD6S2pyuXnsO6xY/5C7Oy0t/L
         E+sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272991; x=1797877791;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MpF4fEPBDeo4PyDXBj5nHqp66bOzI049WuIFsMbGhX8=;
        b=o8QkKWpD64Iva6mHk/vnZxandtcEOIbPk4WG2fefhHJub3Wvkn8xBaXX9eyLyCfQmC
         xy4+BAI9zW/WffjAR1L2H1pZ2Y4wFgTLcQ71XND/oxEw+Zn5kgHRE6YgYpOtswSTXI4C
         tHjlIfN//Z6mK9Ob4JE65CZ67lFdCUotPuZlcDYSp1AJjmsFvPr1zZrIjXfwV4YvlzIg
         yE6JGVvU+XivKT+wWRfOBsDFDEPRsbb8ErRPE5+v9bZRC272Z/GYrB/peF5XO5anscQz
         vXzjr6M4iEDgoYdmxjl1zHw1ZboZXFXyRYNvKDby0cr0ccGD0cjaxCxh0SffZ1+tMj7w
         KlAg==
X-Gm-Message-State: APuU4Z+XEaA/0Eg0Y92GRL5LQ8Ak5pKd7PkwK3rXvWE0konyYz/zpVFQ
	eSIf47gGuYUEgViqYJi+tc/hTNGeKwCxxvqdQ7pelSNmzX7TvTANIeqtMxDDkYrWUBRxk4xM/08
	RFSn0dPtPjg==
X-Received: from dlgj21-n2.prod.google.com ([2002:a05:7023:e55:20b0:1b6:2f33:5381])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cbe2:20b0:1a0:b8f5:872d
 with SMTP id a92af1059eb24-1b6250e2523mr4616849c88.4.1797272991012; Mon, 14
 Dec 2026 10:29:51 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:16 -0800
In-Reply-To: <20261214182919.602130-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182919.602130-13-irogers@google.com>
Subject: [PATCH v13 12/15] perf test symbols: Add session allocation wrapper
 and lock contention tests
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add test_session_alloc_shrink() to tools/perf/tests/symbols.c covering:
- machine__session() and dso__session() resolution.
- perf_session__malloc(), zalloc(), calloc(), realloc(), and strdup().
- perf_session__try_shrink() eviction of unreferenced DSOs.
- Multithreaded contention between unlocked perf_session__shrink() and a
  worker thread exercising dso__find_binary_type() and
  dso__named_symbols() (acquiring dso__data_open_lock and dso__lock()),
  using non-existent paths under a private mkdtemp() directory.
- perf_session__e_machine() -> threads__for_each_thread() multithreaded
  shard lookup without self-deadlock, placing a non-leader thread before
  its leader in the same shard and priming table->last_match to the
  non-leader so thread__e_machine_endian() misses last_match in
  threads__find() and exercises down_write(&table->lock) to update
  table->last_match to the leader.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/symbols.c | 246 +++++++++++++++++++++++++++++++++++++
 1 file changed, 246 insertions(+)

diff --git a/tools/perf/tests/symbols.c b/tools/perf/tests/symbols.c
index 2b28851f0aeb..349ea9eed3af 100644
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
@@ -365,6 +368,245 @@ static int test_dsos_shrink(void)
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
+static int first_thread_tid_cb(struct thread *thread, void *data)
+{
+	*(pid_t *)data = thread__tid(thread);
+	return 1;
+}
+
+static int test_session_alloc_shrink(void)
+{
+	struct perf_session *session = zalloc(sizeof(*session));
+	struct dso *dso;
+	struct thread *th, *leader;
+	pid_t pid = getpid();
+	char tmpdir[] = "/tmp/perf-test-shrink-XXXXXX";
+	char session_path[PATH_MAX], contended_path[PATH_MAX], evict_path[PATH_MAX];
+	char *p1 = NULL, *p2 = NULL, *p3 = NULL, *s = NULL, *tmp;
+	bool tmpdir_created = false;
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
+	if (!mkdtemp(tmpdir)) {
+		pr_debug("mkdtemp failed!\n");
+		goto out;
+	}
+	tmpdir_created = true;
+	snprintf(session_path, sizeof(session_path), "%s/session_dso", tmpdir);
+	snprintf(contended_path, sizeof(contended_path), "%s/contended_dso", tmpdir);
+	snprintf(evict_path, sizeof(evict_path), "%s/evict_dso", tmpdir);
+
+	dso = machine__findnew_dso(&session->machines.host, session_path);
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
+	if (!perf_session__try_shrink(session)) {
+		pr_debug("perf_session__try_shrink failed to evict unreferenced DSO!\n");
+		goto out;
+	}
+	if (perf_session__try_shrink(session)) {
+		pr_debug("perf_session__try_shrink unexpectedly reported freed on empty dsos!\n");
+		goto out;
+	}
+	down_read(&session->machines.host.dsos.lock);
+	if (session->machines.host.dsos.cnt != 0) {
+		up_read(&session->machines.host.dsos.lock);
+		pr_debug("perf_session__try_shrink failed to evict unreferenced DSO!\n");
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
+	dso = machine__findnew_dso(&session->machines.host, contended_path);
+	if (!dso)
+		goto out;
+	{
+		bool was_singlethreaded = perf_singlethreaded;
+		bool saved_lazy = symbol_conf.lazy_load_symbols;
+		struct shrink_lock_race_args race_args = {
+			.dso = dso,
+			.stop = false,
+		};
+		pthread_t worker;
+
+		symbol_conf.lazy_load_symbols = true;
+		perf_set_multithreaded();
+		if (pthread_create(&worker, NULL, shrink_lock_race_worker, &race_args) != 0) {
+			if (was_singlethreaded)
+				perf_set_singlethreaded();
+			symbol_conf.lazy_load_symbols = saved_lazy;
+			dso__put(dso);
+			goto out;
+		}
+		for (int i = 0; i < 200; i++) {
+			struct dso *evict = machine__findnew_dso(&session->machines.host,
+								 evict_path);
+
+			dso__put(evict);
+			perf_session__shrink(session);
+		}
+		atomic_store_explicit(&race_args.stop, true, memory_order_relaxed);
+		pthread_join(worker, NULL);
+		if (was_singlethreaded)
+			perf_set_singlethreaded();
+		symbol_conf.lazy_load_symbols = saved_lazy;
+	}
+	dso__put(dso);
+	perf_session__shrink(session);
+
+	/*
+	 * Verify perf_session__e_machine() -> threads__for_each_thread() does
+	 * not self-deadlock on table->lock when a non-leader thread looks up
+	 * its leader thread in the same shard via machine__find_thread() and
+	 * updates table->last_match under down_write(&table->lock).
+	 */
+	{
+		bool was_singlethreaded = perf_singlethreaded;
+		struct threads_table_entry *table =
+			&session->machines.host.threads.table[(unsigned int)pid %
+							      THREADS__TABLE_SIZE];
+		bool last_match_was_th = false, last_match_updated = false;
+		uint16_t e_machine;
+		pid_t tid = 0;
+
+		perf_set_multithreaded();
+		leader = machine__findnew_thread(&session->machines.host, pid, pid);
+		th = NULL;
+		if (!leader) {
+			if (was_singlethreaded)
+				perf_set_singlethreaded();
+			goto out;
+		}
+		/*
+		 * Pick a non-leader tid in the same shard that
+		 * threads__for_each_thread() visits before @leader so
+		 * perf_session__e_machine_cb() does not short-circuit on
+		 * @leader first.
+		 */
+		for (int k = 1; k <= 64; k++) {
+			pid_t cand_tid = pid + k * THREADS__TABLE_SIZE;
+			pid_t first_tid = -1;
+			struct thread *cand = machine__findnew_thread(&session->machines.host,
+								      pid, cand_tid);
+			if (!cand)
+				break;
+			threads__for_each_thread(&session->machines.host.threads,
+						 first_thread_tid_cb, &first_tid);
+			if (first_tid == cand_tid) {
+				th = cand;
+				tid = cand_tid;
+				break;
+			}
+			machine__remove_thread(&session->machines.host, cand);
+			thread__put(cand);
+		}
+		if (!th) {
+			thread__put(leader);
+			if (was_singlethreaded)
+				perf_set_singlethreaded();
+			pr_debug("failed to place non-leader thread before leader in shard!\n");
+			goto out;
+		}
+		/*
+		 * Creating @th ran thread__init_maps() which reset
+		 * table->last_match back to @leader. Look up @th so
+		 * table->last_match points to @th before calling
+		 * perf_session__e_machine(), forcing threads__find(pid) to miss
+		 * last_match and acquire down_write(&table->lock) to set
+		 * table->last_match = @leader.
+		 */
+		thread__put(machine__find_thread(&session->machines.host, pid, tid));
+		down_read(&table->lock);
+		last_match_was_th = table->last_match && RC_CHK_EQUAL(table->last_match, th);
+		up_read(&table->lock);
+		thread__put(th);
+
+		e_machine = perf_session__e_machine(session, NULL);
+		down_read(&table->lock);
+		last_match_updated = table->last_match && RC_CHK_EQUAL(table->last_match, leader);
+		up_read(&table->lock);
+		thread__put(leader);
+		if (was_singlethreaded)
+			perf_set_singlethreaded();
+		if (e_machine == EM_NONE || !last_match_was_th || !last_match_updated) {
+			pr_debug("perf_session__e_machine failed (e_machine=%u, was_th=%d, updated=%d)!\n",
+				 e_machine, last_match_was_th, last_match_updated);
+			goto out;
+		}
+	}
+
+	ret = TEST_OK;
+out:
+	if (tmpdir_created)
+		rmdir(tmpdir);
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
@@ -992,6 +1234,10 @@ static int test__symbols(struct test_suite *test __maybe_unused, int subtest __m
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
2.56.1.987.g2ec0ab4260-goog

