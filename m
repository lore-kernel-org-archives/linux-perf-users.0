Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400832;
	b=WRbRUIf+JVPCDhQhT+DUgZBjiRkIJF0H2CB+yX+kMrnQn6GWPoF7/ldr7mzpSpsRhgem
	 EPIf9C+Mu5+DR1U8HpY8CiZC7MK/PptD1A+djXHLI7+5p9GuA/k6MaAsDdxnG9/k9HMAN
	 2n7GpyLepPTYMPKueNTPZqrwyuzhHFwXfh5dtKR/8VGHEmkDnBAdBQadYQvExuFWQqgqc
	 YfpyULRtpoOkZEuawgEJOJdqOdMBbH2/AtKIPQ79ZETZQY5C9Rryy89Ka635GfrylSBAr
	 z5QVrDzzWCUxT6VeIo7vOFdT9ZNfLB1guCkZUkD7ciuccIoOi70jSKL1QpDYSL59w1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Kveu+Tt4KH4eyy6cTzQUY4oC+UF40MSKMxgahc5gZdE=;
	b=pXRZjNJK0VP0K9arI2cUlKU/6pmnikv6pwDJXN4Y1iJUiossYJIa8MsFlIF4O0X94Cco
	 kW4fqBp6xlDSv9bNhaVcjQMzXK8Ip3a2IVLJMnWZH/NeKU1CEAYhL5jq1fcg7Cxj41cYL
	 jlGGyoquqfg1br9wAXntAB3lRG+WrBya6XwIsrRucNoya211IWBU1P1iNmInaiFmqaK4y
	 75a33Dbt+ziMz7SdtNC0Ig1fWHZVl4Y3mrZaJ1a8uBmaBrfD2kv10Kp/p+Vj4Iev+nQ0Z
	 zoY/+vwwSfQ3lzDnE+it0AZGUdUpSgpW7uCJtSPoTZHtXZN5xNn7PTERWQKejC+ykyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9bLOMKd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54288606A329;
	Wed, 16 Dec 2026 06:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9bLOMKd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04F61F01565;
	Wed, 16 Dec 2026 06:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400832;
	bh=Kveu+Tt4KH4eyy6cTzQUY4oC+UF40MSKMxgahc5gZdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D9bLOMKdqRwQdUCU7MnRdc2Q4XihjQvEVoALt9iMbbKb8KheL+Qzy7QYC9EiPZLos
	 nAkTxbvS1ko2w0DRs/YIP59OiDeFqvPrbg/gdhRUu3B28iqBz/vAkcvN5GWyQcg+pW
	 4jmEEHq467+LmRCfZgmwaky2Mfz0wN2oq67P2bFDhoBNuNXeZp/GWKF2n1CYSE0Mvq
	 QFEU2WyJmmMpLims6BkLnhzaV4frMbKtVjgQKhJAq2iKepwVoZOaX+AZ1j/fo5DjkG
	 +wPk62kGPBTX7kEzov672OkZZH4HQaIf8SQhtIY7akk33Lle3t9TkFNrttuTecyASc
	 qp8iAGHW2QnIg==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v5 01/29] perf dso: Add lockless fast path in dso__find_binary_type()
Date: Tue, 15 Dec 2026 22:00:02 -0800
Message-ID: <20261216060030.1035826-2-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216060030.1035826-1-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dso__find_binary_type() unconditionally acquires dso__data_open_lock and
dso__lock(dso) before checking whether dso__bintype_searched(dso) is
already set.  It also marks bintype_searched before the search loop and
updates dso->binary_type in place during each candidate check, which
along with sharing the non-atomic bitfield word prevents a lockless
check from being race-free.

Move binary_type (as u8) and bintype_searched out of the bitfield block
in struct dso, defer setting them until the binary type search
completes, and use acquire/release ordering on bintype_searched with
relaxed atomic accesses on binary_type so dso__find_binary_type() can
return locklessly without racing with post-search dso__load() writes.
Also pass is_kallsyms=false to __dso__build_id_filename() for build-id
cache lookups so deferring binary_type does not fall back to kallsyms
for unloaded kernel DSOs, and guard the EMFILE fallback so it does not
clobber a concurrently set binary_type.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 36 ++++++++++++++++++++++--------------
 tools/perf/util/dso.h | 12 ++++++------
 2 files changed, 28 insertions(+), 20 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 5a549c7feca6b4cf..c9e946d0061f8466 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -165,12 +165,14 @@ int dso__read_binary_type_filename(const struct dso *dso,
 		break;
 	}
 	case DSO_BINARY_TYPE__BUILD_ID_CACHE:
-		if (dso__build_id_filename(dso, filename, size, false) == NULL)
+		if (__dso__build_id_filename(dso, filename, size, false,
+					     /*is_kallsyms=*/false) == NULL)
 			ret = -1;
 		break;
 
 	case DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO:
-		if (dso__build_id_filename(dso, filename, size, true) == NULL)
+		if (__dso__build_id_filename(dso, filename, size, true,
+					     /*is_kallsyms=*/false) == NULL)
 			ret = -1;
 		break;
 
@@ -855,6 +857,7 @@ static int dso__find_binary_type_locked(struct dso *dso)
 		dso__symtab_type(dso),
 		DSO_BINARY_TYPE__NOT_FOUND,
 	};
+	enum dso_binary_type type;
 	int i = 0;
 	char *path;
 	bool found = false;
@@ -863,9 +866,9 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 	if (dso__bintype_searched(dso))
 		return dso__binary_type(dso);
-	dso__set_bintype_searched(dso);
 
-	switch (dso__binary_type(dso)) {
+	type = dso__binary_type(dso);
+	switch (type) {
 	case DSO_BINARY_TYPE__KALLSYMS:
 	case DSO_BINARY_TYPE__GUEST_KALLSYMS:
 	case DSO_BINARY_TYPE__VMLINUX:
@@ -874,13 +877,13 @@ static int dso__find_binary_type_locked(struct dso *dso)
 	case DSO_BINARY_TYPE__GUEST_KCORE:
 		/* Nothing to do with kernel images */
 		WARN_ON(!dso__kernel(dso));
-		return dso__binary_type(dso);
+		goto out;
 	case DSO_BINARY_TYPE__BPF_PROG_INFO:
 	case DSO_BINARY_TYPE__BPF_IMAGE:
 	case DSO_BINARY_TYPE__OOL:
 	case DSO_BINARY_TYPE__JAVA_JIT:
 		/* Same for the special DSOs */
-		return dso__binary_type(dso);
+		goto out;
 	case DSO_BINARY_TYPE__GUEST_KMODULE:
 	case DSO_BINARY_TYPE__GUEST_KMODULE_COMP:
 	case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE:
@@ -906,10 +909,9 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 	do {
 		struct nscookie nsc;
-		enum dso_binary_type type = binary_type_data[i++];
 		bool nsenter = false;
 
-		dso__set_binary_type(dso, type);
+		type = binary_type_data[i++];
 
 		errno = 0;
 		path = __dso__get_filename(dso, "", &decomp, type, &nsc, &nsenter);
@@ -928,18 +930,19 @@ static int dso__find_binary_type_locked(struct dso *dso)
 			nsinfo__mountns_exit(&nsc);
 
 		if (found)
-			return type;
+			break;
 		else if (saved_errno == EMFILE)
 			goto open_err;
 
-	} while (dso__binary_type(dso) != DSO_BINARY_TYPE__NOT_FOUND);
+	} while (type != DSO_BINARY_TYPE__NOT_FOUND);
 
-	return dso__binary_type(dso);
+	dso__set_binary_type(dso, type);
+out:
+	dso__set_bintype_searched(dso);
+	return type;
 
 open_err:
 	/* Too many open files.  Allow retry after closing one. */
-	RC_CHK_ACCESS(dso)->bintype_searched = 0;
-	dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
 	return -1;
 }
 
@@ -964,8 +967,10 @@ static int __dso__find_binary_type(struct dso *dso)
 
 	if (ret == -1) {
 		mutex_lock(dso__lock(dso));
+		if (!dso__bintype_searched(dso) &&
+		    dso__binary_type(dso) == DSO_BINARY_TYPE__NOT_FOUND)
+			dso__set_bintype_searched(dso);
 		ret = dso__binary_type(dso);
-		dso__set_bintype_searched(dso);
 		mutex_unlock(dso__lock(dso));
 	}
 
@@ -977,6 +982,9 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
 {
 	int ret;
 
+	if (dso__bintype_searched(dso))
+		return dso__binary_type(dso);
+
 	mutex_lock(&dso__data_open_lock);
 	ret = __dso__find_binary_type(dso);
 	mutex_unlock(&dso__data_open_lock);
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 75483598e093fb1b..1423a7348ae79993 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -369,7 +369,6 @@ DECLARE_RC_STRUCT(dso) {
 	 * the binary or the debug file.  Let's separate them.
 	 */
 	enum dso_binary_type	symtab_type:8;
-	enum dso_binary_type	binary_type:8;
 	enum dso_binary_type	dbginfo_type:8;
 	enum dso_space_type	kernel:2;
 	enum dso_swap_type	needs_swap:2;
@@ -384,8 +383,9 @@ DECLARE_RC_STRUCT(dso) {
 	u8		 short_name_allocated:1;
 	u8		 long_name_allocated:1;
 	u8		 is_64_bit:1;
-	u8		 bintype_searched:1;
 	u8		 debuginfo_searched:1;
+	u8		 binary_type;
+	bool		 bintype_searched;
 	bool		 loaded;
 	/* Under the DSO lock. */
 	enum dso_lazy_names lazy_names;
@@ -979,22 +979,22 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso);
 
 static inline enum dso_binary_type dso__binary_type(const struct dso *dso)
 {
-	return RC_CHK_ACCESS(dso)->binary_type;
+	return __atomic_load_n(&RC_CHK_ACCESS(dso)->binary_type, __ATOMIC_RELAXED);
 }
 
 static inline void dso__set_binary_type(struct dso *dso, enum dso_binary_type bt)
 {
-	RC_CHK_ACCESS(dso)->binary_type = bt;
+	__atomic_store_n(&RC_CHK_ACCESS(dso)->binary_type, (u8)bt, __ATOMIC_RELAXED);
 }
 
 static inline bool dso__bintype_searched(const struct dso *dso)
 {
-	return RC_CHK_ACCESS(dso)->bintype_searched;
+	return __atomic_load_n(&RC_CHK_ACCESS(dso)->bintype_searched, __ATOMIC_ACQUIRE);
 }
 
 static inline void dso__set_bintype_searched(struct dso *dso)
 {
-	RC_CHK_ACCESS(dso)->bintype_searched = 1;
+	__atomic_store_n(&RC_CHK_ACCESS(dso)->bintype_searched, true, __ATOMIC_RELEASE);
 }
 
 static inline bool dso__is_vmlinux(const struct dso *dso)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

