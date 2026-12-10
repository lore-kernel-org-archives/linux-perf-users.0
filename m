Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888968;
	b=NcAg185jqlkyjoDkvnKoFN52knLXV1hN136v/AahhROA4qninNrQU0nly4+L2jEVCy9T
	 ZUVUY3dewsQzEf2j3s7p7UOzcFGzBRDDlvgSJljNLQ5KOYcgkyM4bysJmNjDuekXXrC3S
	 EIiFbvSLY2PtTGdC3qscga3RxrJbRYUVsbc+oUMYOJCcQMH2Npza1djdVE78iUR+y7IBv
	 7Oi5oNz5HBM+zRPXNTeZ1GJXuF8ddIVnnPYSm8oSntHhzmdB8NP2IvINxb7rdBRlk2tjw
	 ezCbtqvHTJfr3Rc1h0A7WFivtULI1WntMgr6nyZXVjeWPfpJmJ8O3LQQzyzH8N3B1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vMTKdsI6r4GPpXJRZqisMgmidrHhh4DlnAagFlA9usE=;
	b=NP+4qQvGZGwcy5i7rV81S2LUUIbDy9fprFTUbj+GcgkXVQY7GaXktEgzV//AMOmr+gmr
	 XHtJNRZznx5Ai8V7XjtLDFaJDCr0evoDsiSxyNAwLIfVoY/bX4vv/w4oMraQbspBV45jl
	 chLvhGbGkEFfBFd2LCMxJikLSBeO5M20Wn5e117aHul63Mr/kSCpbLVAE7BeBNtvw1kuV
	 UrT8S4W0+xOWLmUfaOPc0yLrR8eTitt9Bin9aG0SpBXO0nFOK4PbLAyEqZ0spouOheDgn
	 hAMgz1QqXuDQj+1eEtSyyTXi/lAXdAFwa7VyM8533Ic7urlhxKqDnexo1v84H1brQyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmyLVbXU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6142B606A681;
	Thu, 10 Dec 2026 07:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmyLVbXU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7A61F0092B;
	Thu, 10 Dec 2026 07:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888968;
	bh=vMTKdsI6r4GPpXJRZqisMgmidrHhh4DlnAagFlA9usE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gmyLVbXU7hbNRR7YYK779tFtjuzlTCpn/bmz9pAmckpRygfqtl1xWEYIM/1addQOG
	 9G/1QFHVtcRT9tItVoci6HWpVLkngEqcZdOtWGC+khIksgdmPDzRVwuvLYlIUAug2R
	 BWjUcc+tmQr0lPDkyrNZtyucyQ4sXz1qQqElo5tiasQpG+Nf4WmSfUPZ76kqJCWnsf
	 UQTNgTzWSUeI35r/WXFuTNKF9D4zh3/X6sxM8U5Mabl4aK3NGalKO5cDpJ/HVu+Idg
	 PC7TLjZwJLuAm9O0yFcel7DgimE2OWHRGfFtHRGIIy6WZIL39VmBt04fEqXDcEdbmZ
	 nrTOM+X9WU3OQ==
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
Subject: [PATCH v2 01/26] perf dso: Add lockless fast path in dso__find_binary_type()
Date: Wed,  9 Dec 2026 23:49:01 -0800
Message-ID: <20261210074926.84472-2-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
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

Move binary_type and bintype_searched out of the bitfield block in
struct dso, defer setting them until the binary type search completes,
and use acquire/release ordering on bintype_searched so
dso__find_binary_type() can return dso__binary_type(dso) locklessly
once bintype_searched is set.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 29 +++++++++++++++++------------
 tools/perf/util/dso.h |  8 ++++----
 2 files changed, 21 insertions(+), 16 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 5a549c7feca6b4cf..3785d7e75c80e413 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -855,6 +855,7 @@ static int dso__find_binary_type_locked(struct dso *dso)
 		dso__symtab_type(dso),
 		DSO_BINARY_TYPE__NOT_FOUND,
 	};
+	enum dso_binary_type type;
 	int i = 0;
 	char *path;
 	bool found = false;
@@ -863,9 +864,9 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 	if (dso__bintype_searched(dso))
 		return dso__binary_type(dso);
-	dso__set_bintype_searched(dso);
 
-	switch (dso__binary_type(dso)) {
+	type = dso__binary_type(dso);
+	switch (type) {
 	case DSO_BINARY_TYPE__KALLSYMS:
 	case DSO_BINARY_TYPE__GUEST_KALLSYMS:
 	case DSO_BINARY_TYPE__VMLINUX:
@@ -874,13 +875,13 @@ static int dso__find_binary_type_locked(struct dso *dso)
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
@@ -906,10 +907,9 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 	do {
 		struct nscookie nsc;
-		enum dso_binary_type type = binary_type_data[i++];
 		bool nsenter = false;
 
-		dso__set_binary_type(dso, type);
+		type = binary_type_data[i++];
 
 		errno = 0;
 		path = __dso__get_filename(dso, "", &decomp, type, &nsc, &nsenter);
@@ -928,18 +928,19 @@ static int dso__find_binary_type_locked(struct dso *dso)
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
 
@@ -964,7 +965,8 @@ static int __dso__find_binary_type(struct dso *dso)
 
 	if (ret == -1) {
 		mutex_lock(dso__lock(dso));
-		ret = dso__binary_type(dso);
+		dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
+		ret = DSO_BINARY_TYPE__NOT_FOUND;
 		dso__set_bintype_searched(dso);
 		mutex_unlock(dso__lock(dso));
 	}
@@ -977,6 +979,9 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
 {
 	int ret;
 
+	if (dso__bintype_searched(dso))
+		return dso__binary_type(dso);
+
 	mutex_lock(&dso__data_open_lock);
 	ret = __dso__find_binary_type(dso);
 	mutex_unlock(&dso__data_open_lock);
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 75483598e093fb1b..207e62dd86635659 100644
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
@@ -989,12 +989,12 @@ static inline void dso__set_binary_type(struct dso *dso, enum dso_binary_type bt
 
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
2.56.1.987.g2ec0ab4260-goog

