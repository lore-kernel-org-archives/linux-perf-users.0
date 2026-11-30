Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998058;
	b=W3+MVdvnXSI4zChBVd9xHvmkXppcds3BKV8cM7t0AbwE2wCGMDKOmy/uDMGFXYYCV3QZ
	 0zl2u606bug56PbvBBafkSxuRH+koy7dt1mjjaaiNwvl8Aer44lbg5BoddrCqggtbzdye
	 HTCdhXBu83sNz+5a9Qy3FeIUPrZKsZhVdG9l5NEtg/GSctkJ3L3IbKRWo5eayYbdMECy+
	 XUBORSSFrnOy7NYYdnjWLSqG8E6QFQm+pQ5Cm5X4FOdQLveqKU9vJsPohAFL8L4Ug1teP
	 Bu4rh+IetaB0vm2+d8kO+I3ZBAnFzLLJEY7iARkK4OBvjzBleX+US4w3+6B7avxoumw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fzhpZfQ1dnZKhPQceN1Zt7AOmX0bquGNP6Z3Link4Yk=;
	b=HgWYq+ot1u0J6o3j9MtoRSs9feEDAOFRyxt43C8G4a9cVXnIdc0Jf8dBc6W7RwJR/haU
	 00WyF5xnWryWSslRhoRs+aCMK4Uf3VGBWHVg0BVEj/4JFP7HSjf9i7gE0ahdd2WsbP1oI
	 onjlan3uWHSi4LksqWo2nc92wZmlT98fUn7Twq6zBBrtNGl30NLxiI4Eyia2jQdATYi6p
	 1fpl8hr8oyghU1Uk7hhi+fv7jWxE84Ov3w4jWFMk64iCzzNt/ePIBIIV7qZl3bG+DU+d9
	 BZXCPWfTGphuX9U8HSoV1OMsNu2sSWZ5P2kphFGNHxEu324K/opt+7YW+CZCRpfkYHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTHAJQ9o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C48460A262E;
	Mon, 30 Nov 2026 00:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTHAJQ9o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEB131F00A02;
	Mon, 30 Nov 2026 00:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998058;
	bh=fzhpZfQ1dnZKhPQceN1Zt7AOmX0bquGNP6Z3Link4Yk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YTHAJQ9odYLqL5QV7RKUK8RcRy0ReqNTr+2mS2tfqS/tfyLiByUFPqIZ4xcHM0TDV
	 eNPncG+aGTT5pPJ7fkdDAD/Qoav3XnsiyHT4Emk2tRkcgB1i1aESJdCJCRumBVGGdl
	 yU9uhef/XezFh06MQSeGlsmqabzuxEanPcsKorVkDl2nNHug2Z5PW27i7M5+ZwSnoQ
	 w2NNIXC3HORYBfFrXytuk073ETrqTicgaZMFv1k1v6UoejJRhd9z0sAYm5r0g/RvrW
	 sSip98WE3gdUjW5lYNTEU8c9shxRW3WiVcvCsTdlCzoiOOnn7/PpLnzasHJgU4Wx99
	 F6ACAG0q1OD+Q==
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
	Athira Rajeev <atrajeev@linux.ibm.com>
Subject: [PATCH v5 10/11] perf tools: Scope mount namespace entry in dso__load()
Date: Sun, 29 Nov 2026 16:20:44 -0800
Message-ID: <20261130002045.1964237-11-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130002045.1964237-1-namhyung@kernel.org>
References: <20261130002045.1964237-1-namhyung@kernel.org>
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

Enter the target mount namespace only for the specific binary types
that need it in dso__load(), pre-checking
dso__read_binary_type_filename() before entering the namespace for
non-DEBUGLINK types to avoid empty namespace entries, and use
filename__read_build_id_ns() for BUILDID_DEBUGINFO lookup and in
symbol-minimal's dso__load_sym() so it does not read the wrong
build-id from the host filesystem.

Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/symbol-minimal.c |  4 ++-
 tools/perf/util/symbol.c         | 53 ++++++++++++++++++--------------
 2 files changed, 33 insertions(+), 24 deletions(-)

diff --git a/tools/perf/util/symbol-minimal.c b/tools/perf/util/symbol-minimal.c
index fa87c2d9de2a13ae..16f7b96502cecfc4 100644
--- a/tools/perf/util/symbol-minimal.c
+++ b/tools/perf/util/symbol-minimal.c
@@ -348,7 +348,9 @@ int dso__load_sym(struct dso *dso, struct map *map __maybe_unused,
 	if (ret >= 0)
 		RC_CHK_ACCESS(dso)->is_64_bit = ret;
 
-	if (filename__read_build_id(ss->name, &bid) > 0)
+	if (filename__read_build_id_ns(ss->name, &bid,
+				       dso_binary_type__needs_ns(ss->type) ?
+				       dso__nsinfo(dso) : NULL) > 0)
 		dso__set_build_id(dso, &bid);
 	return 0;
 }
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index d6a841dadcad0f9c..5f26605526fd6324 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -2322,17 +2322,6 @@ int dso__load(struct dso *dso, struct map *map)
 	const char *map_path = dso__long_name(dso);
 
 	mutex_lock(dso__lock(dso));
-	perfmap = is_perf_pid_map_name(map_path);
-
-	if (perfmap) {
-		if (dso__nsinfo(dso) &&
-		    (dso__find_perf_map(newmapname, sizeof(newmapname),
-					dso__nsinfo_ptr(dso)) == 0)) {
-			map_path = newmapname;
-		}
-	}
-
-	nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
 
 	/* check again under the dso->lock */
 	if (dso__loaded(dso)) {
@@ -2356,8 +2345,16 @@ int dso__load(struct dso *dso, struct map *map)
 
 	dso__set_adjust_symbols(dso, false);
 
+	perfmap = is_perf_pid_map_name(map_path);
 	if (perfmap) {
+		if (dso__nsinfo(dso) &&
+		    (dso__find_perf_map(newmapname, sizeof(newmapname),
+					dso__nsinfo_ptr(dso)) == 0)) {
+			map_path = newmapname;
+		}
+		nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
 		ret = dso__load_perf_map(map_path, dso);
+		nsinfo__mountns_exit(&nsc);
 		dso__set_binary_type(dso, DSO_BINARY_TYPE__JAVA_JIT);
 		dso__set_symtab_type(dso, ret > 0
 				? DSO_BINARY_TYPE__JAVA_JIT
@@ -2380,7 +2377,7 @@ int dso__load(struct dso *dso, struct map *map)
 		struct build_id bid = { .size = 0, };
 
 		__symbol__join_symfs(name, PATH_MAX, dso__long_name(dso));
-		if (filename__read_build_id(name, &bid) > 0)
+		if (filename__read_build_id_ns(name, &bid, dso__nsinfo(dso)) > 0)
 			dso__set_build_id(dso, &bid);
 	}
 
@@ -2393,28 +2390,39 @@ int dso__load(struct dso *dso, struct map *map)
 		struct symsrc *ss = &ss_[ss_pos];
 		bool next_slot = false;
 		bool is_reg;
-		bool nsexit;
+		bool nsenter;
 		bool chroot = false;
 		int bfdrc = -1;
 		int sirc = -1;
 
 		enum dso_binary_type symtab_type = binary_type_symtab[i];
 
-		nsexit = (symtab_type == DSO_BINARY_TYPE__BUILD_ID_CACHE ||
-		    symtab_type == DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO);
-
 		if (!dso__is_compatible_symtab_type(dso, kmod, symtab_type))
 			continue;
 
-		if (dso__read_binary_type_filename(dso, symtab_type,
+		/*
+		 * Only DEBUGLINK accesses files when building the filename;
+		 * pre-check other types to skip empty mount namespace entries.
+		 */
+		if (symtab_type != DSO_BINARY_TYPE__DEBUGLINK &&
+		    dso__read_binary_type_filename(dso, symtab_type,
 						   root_dir, name, PATH_MAX))
 			continue;
 
-		if (nsexit)
-			nsinfo__mountns_exit(&nsc);
+		nsenter = dso_binary_type__needs_ns(symtab_type);
+		if (nsenter)
+			nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
+
+		if (symtab_type == DSO_BINARY_TYPE__DEBUGLINK &&
+		    dso__read_binary_type_filename(dso, symtab_type,
+						   root_dir, name, PATH_MAX)) {
+			if (nsenter)
+				nsinfo__mountns_exit(&nsc);
+			continue;
+		}
 
 		is_reg = is_regular_file(name);
-		if (!is_reg && errno == ENOENT && dso__nsinfo(dso)) {
+		if (!is_reg && errno == ENOENT && nsenter && dso__nsinfo(dso)) {
 			char *new_name = dso__filename_with_chroot(dso, name);
 			if (new_name) {
 				is_reg = is_regular_file(new_name);
@@ -2431,8 +2439,8 @@ int dso__load(struct dso *dso, struct map *map)
 		if (is_reg && bfdrc < 0)
 			sirc = symsrc__init(ss, dso, name, symtab_type);
 
-		if (nsexit)
-			nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
+		if (nsenter)
+			nsinfo__mountns_exit(&nsc);
 
 		if (bfdrc > 0) {
 			dso__set_symtab_type(dso, symtab_type);
@@ -2500,7 +2508,6 @@ int dso__load(struct dso *dso, struct map *map)
 out:
 	dso__set_loaded(dso);
 	mutex_unlock(dso__lock(dso));
-	nsinfo__mountns_exit(&nsc);
 
 	return ret;
 }
-- 
2.56.1.839.g22a8290db9-goog

