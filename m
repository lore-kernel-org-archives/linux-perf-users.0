Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400437;
	b=AMuSdotM7wsk8eOLZLWtcxU7tL8mTYKJbPwOzwH3ZhOrJpaZR1/0MOqx7amp8jNA0piC
	 U/pqzgfmv5ZAHjRiwV6+458X2CdWZtKrxYmVKx1JL4zEuYe/AESH9BR2XsNPmIEbzyOCa
	 j9suFnvFXP26z0pTCyuIp/4s7upILG3xuPCRnsB8s1jrwuXKjyye+y+Z5RXGfAGMNhIw6
	 m9jhRmgCprMrlP1iLFHmIXWYtQVzQhDdaO/bwFLUaz+8MewacyzAIMyndCHHjgUjAux6Y
	 4m0/jXPmQAp4gDRTUycDa3N9meAM65iHKa0PTNxv52sZPEla2gxFHwrLBHVfeja+Jeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=hvoKK1s0yakBIS2Otxq2JJ0NoYnMJtpIbJOIa7bxpiI=;
	b=iN6hckMqZWdpsC6kB1oOUR4DSxmUNdkBWvzjiURL3pbBhY60/AxzJkOGXb+4tEnWHove
	 dxtHLaH7xOmuURPos10+N13X8Yhalo3lbgrJBbKeJapfF2pVSp4O8LRhsaZwCkZNzakM+
	 LqNzO7XWZnwchxrXZgBrJZYEdffcc9LO9yD0oxBNpyIaHW+YwEEQxgjKZVDIkIb2ntN7x
	 NIVVa6LDlfIh+BjKapHQeU8oEgmZlRCH3/oT1WYw4D1RXsalrBy4XDOYxK7ilaY0T9b2C
	 kPPpeVzoM5+uAM+4oAL40+zu7KXfd9Z6TRBirVCE/1owsPPuhDaaHKNRjSUiuWM4TQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YoJME9g2;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC639606A32C
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC639606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YoJME9g2
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1874712eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400436; x=1798005236; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvoKK1s0yakBIS2Otxq2JJ0NoYnMJtpIbJOIa7bxpiI=;
        b=YoJME9g2/SP1R5XpHReqGeLX6Y7+gTTAQaTKJdn6J5EtzdR+AklLDWpWHj51Y/a4XE
         ZpLZAtjpxIzMuGcEo+yUm5vaRKHC0+Znofdt6zLLrT6oVsIW0PwseFCVg0KuvlQvqmwN
         CMWrHkYzxr5+7wpiBKU6YmV2/SfkgrhL65LLzfcPgMvv0mDLwtVJ3kFfhqeXxM2Y2alX
         gEP5cn1ds+lgXpVFU6ouk0sj36u5/xfUbYp/5B535b0hU8ufAnG7rq4RKYrVI3wb3wbI
         aM4zV6TGwos12FKsg1ZvPUfyPhYq3S+M998/wfPS/ZfpaTFBZO8Acc4Xqj6RcuLHcvPJ
         VwEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400436; x=1798005236;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hvoKK1s0yakBIS2Otxq2JJ0NoYnMJtpIbJOIa7bxpiI=;
        b=Eaze9KzN0+L9o6+bTe9Ly4o3S0IOKNoRl3I71O9x2dJCTosfiziQeW7qOrayIeBOnv
         olydavzW9Fza33e63RsTNtJsQkunO1w8Nl0heiV649a9JecGuEQ0MErfpufNRgwMVjC9
         uqOBj0PApUD0DJxivzFCiYlNbAnmp4lRtriQ/pNMHBlT56WAc6wP9vUxvsHLXBgLIUUy
         getuoBj0xsGQ7Jg1q9RkbfFzxuBdPmTaBZ8HL4UaGQxxuaPis04oxO8FMYSmaJfBFTNH
         9kIaJz0N6jQS9/VpwJckc9En0ODVAZO0DuTlegSil3wyxB+YG6bzEQLPSFkRPJ9bhdhY
         ZR5g==
X-Gm-Message-State: AB4q+uEdGTw5751nhlgl9/2HELK110oL7J0Me7Pg8VysgkXlGpbq8bcx
	4nLVgusLWqoA1cNVUxaWWKxFBzcg2ZNQnSiXeTuJDGzoFarWfLqzRJfvPRyfvlq6+HPgeGJCqCj
	CYGyDSJcsRw==
X-Received: from dybuo22.prod.google.com ([2002:a05:7301:c016:b0:38a:2acc:28c2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:1913:b0:36f:551:2bd5
 with SMTP id 5a478bee46e88-38a54367d13mr2354792eec.32.1797400435575; Tue, 15
 Dec 2026 21:53:55 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:03 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-15-irogers@google.com>
Subject: [PATCH v14 14/24] perf dso: Synchronize dso->data.file_size and avoid
 TOCTOU in readers
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

close_data_fd() resets dso->data.file_size = 0 while holding
dso__data_open_lock (for example via close_first_dso() under
RLIMIT_NOFILE pressure or dso__data_close()), while
dso__data_file_size(), dso__data_size(), data_read_write_offset(), and
addr_filter__entire_dso() read dso->data.file_size locklessly without
synchronization.

This causes two issues under concurrent file-descriptor closing:
1. Plain 64-bit loads/stores race on dso->data.file_size (and can tear
   on 32-bit targets).
2. A reader can observe file_size != 0 in dso__data_file_size() and
   then re-read file_size == 0 after a concurrent close_data_fd(),
   causing spurious -1 failures in dso__data_read_offset() or spurious
   0 sizes in dso__data_size() and addr_filter__entire_dso().

Guard dso->data.file_size with the per-DSO dso->data.cache_lock
(annotated with __guarded_by(&cache_lock) and accessed via
RC_CHK_ACCESS(dso)->data.file_size under dso__cache_lock(dso) so Clang
thread-safety analysis matches the lock expression directly, keeping
cached reads concurrent without touching global dso__data_open_lock and
avoiding 64-bit atomics that require -latomic on 32-bit targets; lock
order is strictly dso__data_open_lock -> leaf cache_lock). Add a
single-lock fast path in data_read_write_offset() so cached reads
validate file_size and copy the first cached chunk from dso->data.cache
under one down_read(dso__cache_lock(dso)) acquisition (falling through
to cached_io() only for any remaining bytes), add
dso__data_set_file_size() for external/BPF writers, return the observed
size via an out-parameter from __dso__data_file_size(), switch
addr_filter__entire_dso() to dso__data_size(), and remove the now-unused
dso__data_file_size() helper whose return convention encouraged TOCTOU
re-reads.

Fixes: c3fbd2a606c5 ("perf tools: Add file size check and factor dso__data_read_offset")
Fixes: 33bdedcea2d7 ("perf tools: Protect dso cache fd with a mutex")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/auxtrace.c |   6 ++-
 tools/perf/util/dso.c      | 108 ++++++++++++++++++++++++++++++-------
 tools/perf/util/dso.h      |   4 +-
 tools/perf/util/machine.c  |   2 +-
 4 files changed, 96 insertions(+), 24 deletions(-)

diff --git a/tools/perf/util/auxtrace.c b/tools/perf/util/auxtrace.c
index 1a69a102db6c..a5d87ff05c06 100644
--- a/tools/perf/util/auxtrace.c
+++ b/tools/perf/util/auxtrace.c
@@ -2962,14 +2962,16 @@ static int find_dso_sym(struct dso *dso, const char *sym_name, u64 *start,
 
 static int addr_filter__entire_dso(struct addr_filter *filt, struct dso *dso)
 {
-	if (dso__data_file_size(dso, NULL)) {
+	off_t size = dso__data_size(dso, NULL);
+
+	if (size < 0) {
 		pr_err("Failed to determine filter for %s\nCannot determine file size.\n",
 		       filt->filename);
 		return -EINVAL;
 	}
 
 	filt->addr = 0;
-	filt->size = dso__data(dso)->file_size;
+	filt->size = size;
 
 	return 0;
 }
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index b3f52471cb3c..cf883e452f2f 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -755,7 +755,9 @@ static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__data_open
 	if (dso_data->fd >= 0) {
 		close(dso_data->fd);
 		dso_data->fd = -1;
+		down_write(&dso_data->cache_lock);
 		dso_data->file_size = 0;
+		up_write(&dso_data->cache_lock);
 		dso__list_del(dso_data);
 	}
 }
@@ -1091,10 +1093,11 @@ static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
 	return size;
 }
 
-static int bpf_size(struct dso *dso)
+static int bpf_size(struct dso *dso, u64 *size_out)
 {
 	struct bpf_prog_info_node *node;
 	struct dso_bpf_prog *dso_bpf_prog = dso__bpf_prog(dso);
+	u64 len;
 
 	node = perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_prog->id);
 	if (!node || !node->info_linear) {
@@ -1102,7 +1105,9 @@ static int bpf_size(struct dso *dso)
 		return -1;
 	}
 
-	dso__data(dso)->file_size = node->info_linear->info.jited_prog_len;
+	len = node->info_linear->info.jited_prog_len;
+	dso__data_set_file_size(dso, len);
+	*size_out = len;
 	return 0;
 }
 #endif // HAVE_LIBBPF_SUPPORT
@@ -1347,13 +1352,44 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 	return r;
 }
 
-static int file_size(struct dso *dso, struct machine *machine)
+static int __dso__data_file_size(struct dso *dso, struct machine *machine,
+				 u64 *size_out)
 {
 	int ret = 0;
 	struct stat st;
 
+	/*
+	 * Fast path: read cached file_size under the per-DSO cache_lock so
+	 * cached reads stay concurrent and never stall on the global
+	 * dso__data_open_lock.
+	 */
+	down_read(dso__cache_lock(dso));
+	if (RC_CHK_ACCESS(dso)->data.file_size) {
+		*size_out = RC_CHK_ACCESS(dso)->data.file_size;
+		up_read(dso__cache_lock(dso));
+		return 0;
+	}
+	up_read(dso__cache_lock(dso));
+
 	mutex_lock(&dso__data_open_lock);
+	down_read(dso__cache_lock(dso));
+	if (RC_CHK_ACCESS(dso)->data.file_size) {
+		*size_out = RC_CHK_ACCESS(dso)->data.file_size;
+		up_read(dso__cache_lock(dso));
+		goto out;
+	}
+	up_read(dso__cache_lock(dso));
 
+	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR) {
+		ret = -1;
+		goto out;
+	}
+#ifdef HAVE_LIBBPF_SUPPORT
+	if (dso__binary_type(dso) == DSO_BINARY_TYPE__BPF_PROG_INFO) {
+		mutex_unlock(&dso__data_open_lock);
+		return bpf_size(dso, size_out);
+	}
+#endif
 	/*
 	 * dso__data(dso)->fd might be closed if other thread opened another
 	 * file (dso) due to open file limit (RLIMIT_NOFILE).
@@ -1372,25 +1408,21 @@ static int file_size(struct dso *dso, struct machine *machine)
 		dso__data(dso)->status = DSO_DATA_STATUS_ERROR;
 		goto out;
 	}
-	dso__data(dso)->file_size = st.st_size;
+	down_write(dso__cache_lock(dso));
+	RC_CHK_ACCESS(dso)->data.file_size = (u64)st.st_size;
+	up_write(dso__cache_lock(dso));
+	*size_out = (u64)st.st_size;
 
 out:
 	mutex_unlock(&dso__data_open_lock);
 	return ret;
 }
 
-int dso__data_file_size(struct dso *dso, struct machine *machine)
+void dso__data_set_file_size(struct dso *dso, u64 file_size)
 {
-	if (dso__data(dso)->file_size)
-		return 0;
-
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR)
-		return -1;
-#ifdef HAVE_LIBBPF_SUPPORT
-	if (dso__binary_type(dso) == DSO_BINARY_TYPE__BPF_PROG_INFO)
-		return bpf_size(dso);
-#endif
-	return file_size(dso, machine);
+	down_write(dso__cache_lock(dso));
+	RC_CHK_ACCESS(dso)->data.file_size = file_size;
+	up_write(dso__cache_lock(dso));
 }
 
 /**
@@ -1402,22 +1434,60 @@ int dso__data_file_size(struct dso *dso, struct machine *machine)
  */
 off_t dso__data_size(struct dso *dso, struct machine *machine)
 {
-	if (dso__data_file_size(dso, machine))
+	u64 sz = 0;
+
+	if (__dso__data_file_size(dso, machine, &sz))
 		return -1;
 
 	/* For now just estimate dso data size is close to file size */
-	return dso__data(dso)->file_size;
+	return sz;
 }
 
 static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 				      u64 offset, u8 *data, ssize_t size,
 				      bool out)
 {
-	if (dso__data_file_size(dso, machine))
+	u64 sz = 0;
+
+	/*
+	 * Fast path: validate offset against cached file_size and serve the
+	 * first cached chunk under one dso__cache_lock(dso) acquisition,
+	 * falling back to cached_io() only for any remaining bytes.
+	 */
+	if (out && size > 0 && offset + (u64)size >= offset) {
+		down_read(dso__cache_lock(dso));
+		sz = RC_CHK_ACCESS(dso)->data.file_size;
+		if (sz) {
+			struct dso_cache *cache;
+
+			if (offset > sz) {
+				up_read(dso__cache_lock(dso));
+				return -1;
+			}
+			cache = __dso_cache__find(dso, offset);
+			if (cache) {
+				ssize_t r = dso_cache__memcpy(cache, offset, data,
+							      size, true);
+				ssize_t rest;
+
+				up_read(dso__cache_lock(dso));
+				if (r <= 0 || r == size)
+					return r;
+				rest = cached_io(dso, machine, offset + r,
+						 data + r, size - r, out);
+				return rest < 0 ? rest : r + rest;
+			}
+			up_read(dso__cache_lock(dso));
+			return cached_io(dso, machine, offset, data, size, out);
+		}
+		up_read(dso__cache_lock(dso));
+	}
+
+	if (__dso__data_file_size(dso, machine, &sz))
 		return -1;
 
 	/* Check the offset sanity. */
-	if (offset > dso__data(dso)->file_size)
+	if (offset > sz)
 		return -1;
 
 	if (offset + size < offset)
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 128f8adad6b5..a9c37744f9d4 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -311,7 +311,7 @@ struct dso_data {
 	int		 fd;
 	int		 status;
 	u32		 status_seen;
-	u64		 file_size;
+	u64		 file_size __guarded_by(&cache_lock);
 #ifdef HAVE_LIBUNWIND_SUPPORT
 	u64		 elf_base_addr;
 	u64		 debug_frame_offset;
@@ -951,7 +951,7 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
-int dso__data_file_size(struct dso *dso, struct machine *machine);
+void dso__data_set_file_size(struct dso *dso, u64 file_size);
 off_t dso__data_size(struct dso *dso, struct machine *machine);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size);
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 5fbc5941a2bc..1bf1838e3f1b 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -799,7 +799,7 @@ static int machine__process_ksymbol_register(struct machine *machine,
 		}
 		if (event->ksymbol.ksym_type == PERF_RECORD_KSYMBOL_TYPE_OOL) {
 			dso__set_binary_type(dso, DSO_BINARY_TYPE__OOL);
-			dso__data(dso)->file_size = event->ksymbol.len;
+			dso__data_set_file_size(dso, event->ksymbol.len);
 			dso__set_loaded(dso);
 		} else if (event->ksymbol.ksym_type == PERF_RECORD_KSYMBOL_TYPE_BPF &&
 			   is_bpf_image(event->ksymbol.name)) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

