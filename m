Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400443;
	b=pb480JmpoEpPfzPu6nZEbaB9G93Nd5OZywtKUQpjC5VMogdVxBjDkz5lZ4/AkR/0P7kg
	 hzhgZY+Xml8e+FxGFmDpOjdH1W18ahhGaTgZfAnoqow3wrLMW5tWyirjhkIJzyolbWvii
	 rgyOYreLRHxQHjpx71bP7QNHEx6+aee+EvHr4dL6MZmMGWggRtwHwvRW3S488vzRZDhSf
	 hEahEOGnRg7HBnsslYDC8I502jtBmQwk1ihXcgX0gQnClH7rQCZ9SvbqpfA9WvQRo734P
	 TrDI7zeaIVySHudM8lPUuwGR7lGshUXccaWpPo34kJyj/tCxGhTAjxk4k52lR/xc1aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Opv90NJCBlcuQEz1QzSDBKYVUaHAW5E3zMKVsO3uHlI=;
	b=wG8mv6OH1FNtJa6jAop91DAvvpvW0pFvG6acji1OuGFyifihPnTzw/Mmh6Zd9P0DZsN8
	 mbYCY4p6L0RLTAoruazLXtbbY75Nb1Ssxc/giPciHFeaLyNExPSaiip43iW6WNuefh/Mg
	 bA8HLIsXR1JGBDMpbQnm5wBhEb/bNK3N26zl6V00qloatdxDF/yCCdQ77GgokPkCnAmVr
	 7j1P5M6MhURn/xZv+oUymoEOSvRjhgZVKBvu9CgjIxYv7EDGWdpPykaiowZKav43zyA80
	 2CTt/lRJxusk/cGYKYPP+j9WFxDEbZbDKvFb31i70kUpClnhEJWWl/LlMem/aqvktuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qRjqYEZK;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D3E606A336
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D3E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qRjqYEZK
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so2004406eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400442; x=1798005242; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Opv90NJCBlcuQEz1QzSDBKYVUaHAW5E3zMKVsO3uHlI=;
        b=qRjqYEZKTz9HHqzuOFYbtkhRNzQeB2B2mV8stDqQDNFG4WaQ7UZeADgnJHIplzeH8K
         /WTKNtENqYraxC4CFL43ubJzLb313GcYZ0hicm5SICu9Je3RSGS5giYJanJLDSDulR7V
         Lq6XV6fHQXwe5fMEadzSXw3irKwdT6snRL6vIybimRf0SiV1n+eJ/KN6zsv3jB995F+m
         GI1G0IJ6q45/ZPdYGTRzug3WjX5IGO8FmWZ9hRshZAfIDTqhOyFjVBMo98+VlIcAQ/ON
         jJiX1e2yVHMnQrp/n2+fZSkl3YvkmAdoy21U1zynwk72EUnPkqbuVYjEvRjUR1mAFQTz
         A24A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400442; x=1798005242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Opv90NJCBlcuQEz1QzSDBKYVUaHAW5E3zMKVsO3uHlI=;
        b=LZpYVI+JQLRByln6EcoKEY4cwh+R5ryWPXYiM/7EjDp6s4eguSSZOdN/J0SBrkVrDu
         qS/6MM0dwn3Tz9yiHgPhZzmBcYXAAjGfKwRPHF9S5X99uRd8AtWFkhr2y46TMvdDJ/Rp
         NADJPtF61SBYQDt9kU5LL0ncopc9A7Wta6JQNZRlQpxhZnKy7vlRy1kNi+rpyJZvdyj7
         /P+H0xpJWE6LTZjQXWf9nguim0inRUCA7JgeaJFWip8Hq1tYcGmMi3tjmr7YfTRC/oJ/
         rPzngJHFC6VlgGXGlkCS7tmaiKx7L5eLFZ2yacnq9YnrXIDsNT2ovKsQVOmC61Kx6axC
         bp0g==
X-Gm-Message-State: AB4q+uEztJXINBqDjTi879yGWAriKX3U8PyiXraObpZSB94GaJVnyK4B
	9SqGD4e3xL7bLqZZq0OStmA/e3pLnSQN+rSxa4ns/q5URH1f1i+O8x3mfZj+bXe1Jy4Bk4cpKaJ
	fX09fANig0Q==
X-Received: from dysr24.prod.google.com ([2002:a05:693c:88d8:b0:387:516e:e611])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8185:b0:387:428e:611e
 with SMTP id 5a478bee46e88-38a577bba9bmr1291908eec.23.1797400442166; Tue, 15
 Dec 2026 21:54:02 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:06 -0800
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
Message-ID: <20261216055313.281856-18-irogers@google.com>
Subject: [PATCH v14 17/24] perf unwind-libdw: Refcount Dwfl_Module dso
 userdata and synchronize invalidation
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

During libdw DWARF unwinding, __report_module() stores a raw,
un-refcounted struct dso * pointer in each Dwfl_Module's userdata on
maps->libdw_addr_space_dwfl, which __find_debuginfo() later dereferences
to lock dso__lock(dso). In addition, maps__libdw_addr_space_dwfl() was
read and cleared outside maps__lock(maps), allowing concurrent map
mutations or unwinding to double-free dwfl_ui_ti or use it while active,
and maps__fixup_overlap_and_insert() never invalidated stale modules on
overlapping ELF mappings.

Fix these lifecycle and concurrency issues:
- Guard maps->libdw_addr_space_dwfl and a generation counter under
  maps__lock(maps): map mutations detach the cached Dwfl and bump the
  generation before up_write(maps__lock(maps)), then free it via
  libdw__free_dwfl() after unlocking.
- In libdw__get_entries(), detach ownership of dwfl_ui_ti via
  maps__take_libdw_addr_space_dwfl() for the duration of the unwind (and
  remove the bogus static qualifier on local pointer ui and fix the
  dwfl_begin() failure leak), re-attaching via
  maps__put_libdw_addr_space_dwfl() only if no concurrent invalidation
  or replacement occurred.
- Invalidate maps->libdw_addr_space_dwfl in
  maps__fixup_overlap_and_insert() and maps__merge_in() when an overlap
  can stale a cached Dwfl_Module, skipping anonymous/pseudo mappings and
  same-DSO same-base mprotect() VMA splits so the persistent Dwfl cache
  is not thrashed.
- Hold a dso__get() reference on Dwfl_Module userdata in
  __report_module() and release all module references via
  dwfl_getmodules() before dwfl_end() in libdw__free_dwfl().

Fixes: 6b2658b3f36a ("perf unwind-libdw: Don't discard loaded ELF/DWARF after every unwind")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/maps.c         | 147 +++++++++++++++++++++++++++------
 tools/perf/util/maps.h         |   4 +-
 tools/perf/util/unwind-libdw.c |  39 +++++++--
 tools/perf/util/unwind-libdw.h |   2 +-
 4 files changed, 153 insertions(+), 39 deletions(-)

diff --git a/tools/perf/util/maps.c b/tools/perf/util/maps.c
index 770ce43a4ce3..90c8d805e148 100644
--- a/tools/perf/util/maps.c
+++ b/tools/perf/util/maps.c
@@ -12,6 +12,7 @@
 #include "ui/ui.h"
 #include "unwind.h"
 #include "unwind-libdw.h"
+#include "vdso.h"
 #include <internal/rc_check.h>
 
 /*
@@ -44,7 +45,8 @@ DECLARE_RC_STRUCT(maps) {
 	uint16_t	 e_machine;
 #endif
 #ifdef HAVE_LIBDW_SUPPORT
-	void		*libdw_addr_space_dwfl;
+	void		*libdw_addr_space_dwfl __guarded_by(&lock);
+	unsigned int	 libdw_addr_space_dwfl_gen __guarded_by(&lock);
 #endif
 	refcount_t	 refcnt;
 	/**
@@ -238,14 +240,85 @@ void maps__set_e_machine(struct maps *maps, uint16_t e_machine)
 }
 #endif
 #ifdef HAVE_LIBDW_SUPPORT
-void *maps__libdw_addr_space_dwfl(const struct maps *maps)
+static void *__maps__detach_libdw_addr_space_dwfl(struct maps *maps)
+	__must_hold(maps__lock(maps))
 {
-	return RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl;
+	void *dwfl = RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl;
+
+	RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl = NULL;
+	RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl_gen++;
+	return dwfl;
 }
 
-void maps__set_libdw_addr_space_dwfl(struct maps *maps, void *dwfl)
+void *maps__take_libdw_addr_space_dwfl(struct maps *maps, unsigned int *gen)
+{
+	void *dwfl;
+
+	down_write(maps__lock(maps));
+	dwfl = RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl;
+	RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl = NULL;
+	*gen = RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl_gen;
+	up_write(maps__lock(maps));
+	return dwfl;
+}
+
+void *maps__put_libdw_addr_space_dwfl(struct maps *maps, void *dwfl, unsigned int gen)
+{
+	void *ret = dwfl;
+
+	if (!dwfl)
+		return NULL;
+
+	down_write(maps__lock(maps));
+	if (RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl_gen == gen &&
+	    RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl == NULL) {
+		RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl = dwfl;
+		ret = NULL;
+	}
+	up_write(maps__lock(maps));
+	return ret;
+}
+
+/*
+ * Return true if replacing/splitting @pos with @new could leave a stale
+ * Dwfl_Module in maps->libdw_addr_space_dwfl. Anonymous/pseudo mappings are
+ * never reported via dwfl_report_elf(), and an mprotect() VMA split of the
+ * same DSO at the same load base preserves the existing Dwfl_Module and its
+ * struct dso reference.
+ */
+static bool map__overlap_invalidates_dwfl(const struct map *pos, const struct map *new)
+{
+	const struct dso *pos_dso = map__dso(pos);
+	const struct dso *new_dso = map__dso(new);
+	const char *name;
+
+	if (!pos_dso)
+		return false;
+	name = dso__long_name(pos_dso);
+	if (!name || (name[0] == '[' && !dso__is_vdso(pos_dso)) ||
+	    !strncmp(name, "//", 2))
+		return false;
+	if (RC_CHK_EQUAL(pos_dso, new_dso) &&
+	    strncmp(name, "/tmp/jitted-", 12) != 0 &&
+	    map__start(pos) - map__pgoff(pos) == map__start(new) - map__pgoff(new))
+		return false;
+	return true;
+}
+#else
+static void *__maps__detach_libdw_addr_space_dwfl(struct maps *maps __maybe_unused)
+	__must_hold(maps__lock(maps))
+{
+	return NULL;
+}
+
+static bool map__overlap_invalidates_dwfl(const struct map *pos __maybe_unused,
+					  const struct map *new __maybe_unused)
+{
+	return false;
+}
+
+static void libdw__free_dwfl(void *dwfl __maybe_unused)
 {
-	RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl = dwfl;
 }
 #endif
 
@@ -262,6 +335,7 @@ static void maps__init(struct maps *maps, struct machine *machine)
 #endif
 #ifdef HAVE_LIBDW_SUPPORT
 	RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl = NULL;
+	RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl_gen = 0;
 #endif
 	refcount_set(maps__refcnt(maps), 1);
 	RC_CHK_ACCESS(maps)->nr_maps = 0;
@@ -286,7 +360,8 @@ static void maps__exit(struct maps *maps)
 	zfree(&maps_by_name);
 	unwind__finish_access(maps);
 #ifdef HAVE_LIBDW_SUPPORT
-	libdw__invalidate_dwfl(maps, maps__libdw_addr_space_dwfl(maps));
+	libdw__free_dwfl(RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl);
+	RC_CHK_ACCESS(maps)->libdw_addr_space_dwfl = NULL;
 #endif
 }
 
@@ -616,13 +691,14 @@ static void __maps__remove(struct maps *maps, struct map *map)
 
 void maps__remove(struct maps *maps, struct map *map)
 {
+	void *dwfl;
+
 	down_write(maps__lock(maps));
 	__maps__remove(maps, map);
 	check_invariants(maps);
+	dwfl = __maps__detach_libdw_addr_space_dwfl(maps);
 	up_write(maps__lock(maps));
-#ifdef HAVE_LIBDW_SUPPORT
-	libdw__invalidate_dwfl(maps, maps__libdw_addr_space_dwfl(maps));
-#endif
+	libdw__free_dwfl(dwfl);
 }
 
 /**
@@ -648,18 +724,19 @@ int maps__mutate_mapping(struct maps *maps, struct map *map,
 	int err = 0;
 
 	if (maps) {
+		void *dwfl;
+
 		down_write(maps__lock(maps));
 
 		err = mutate_cb(map, data);
 
 		RC_CHK_ACCESS(maps)->maps_by_address_sorted = false;
 		RC_CHK_ACCESS(maps)->maps_by_name_sorted = false;
+		dwfl = __maps__detach_libdw_addr_space_dwfl(maps);
 
 		up_write(maps__lock(maps));
 
-#ifdef HAVE_LIBDW_SUPPORT
-		libdw__invalidate_dwfl(maps, maps__libdw_addr_space_dwfl(maps));
-#endif
+		libdw__free_dwfl(dwfl);
 	} else {
 		err = mutate_cb(map, data);
 	}
@@ -755,6 +832,7 @@ int maps__load_maps(struct maps *maps)
 void maps__remove_maps(struct maps *maps, bool (*cb)(struct map *map, void *data), void *data)
 {
 	struct map **maps_by_address;
+	void *dwfl = NULL;
 	bool removed = false;
 
 	down_write(maps__lock(maps));
@@ -769,12 +847,10 @@ void maps__remove_maps(struct maps *maps, bool (*cb)(struct map *map, void *data
 		}
 	}
 	check_invariants(maps);
+	if (removed)
+		dwfl = __maps__detach_libdw_addr_space_dwfl(maps);
 	up_write(maps__lock(maps));
-	if (removed) {
-#ifdef HAVE_LIBDW_SUPPORT
-		libdw__invalidate_dwfl(maps, maps__libdw_addr_space_dwfl(maps));
-#endif
-	}
+	libdw__free_dwfl(dwfl);
 }
 
 struct symbol *maps__find_symbol(struct maps *maps, u64 addr, struct map **mapp)
@@ -991,7 +1067,8 @@ static int __maps__insert_sorted(struct maps *maps, unsigned int first_after_ind
  * Adds new to maps, if new overlaps existing entries then the existing maps are
  * adjusted or removed so that new fits without overlapping any entries.
  */
-static int __maps__fixup_overlap_and_insert(struct maps *maps, struct map *new)
+static int __maps__fixup_overlap_and_insert(struct maps *maps, struct map *new,
+					    bool *overlapped)
 	__must_hold(maps__lock(maps))
 {
 	int err = 0;
@@ -1070,6 +1147,8 @@ static int __maps__fixup_overlap_and_insert(struct maps *maps, struct map *new)
 		 * necessary than an insert is needed. If the existing entry
 		 * entirely overlaps the existing entry it can just be removed.
 		 */
+		if (overlapped && map__overlap_invalidates_dwfl(pos, new))
+			*overlapped = true;
 		if (before) {
 			map__put(maps_by_address[i]);
 			maps_by_address[i] = before;
@@ -1172,11 +1251,16 @@ static int __maps__fixup_overlap_and_insert(struct maps *maps, struct map *new)
 
 int maps__fixup_overlap_and_insert(struct maps *maps, struct map *new)
 {
+	bool overlapped = false;
+	void *dwfl = NULL;
 	int err;
 
 	down_write(maps__lock(maps));
-	err =  __maps__fixup_overlap_and_insert(maps, new);
+	err = __maps__fixup_overlap_and_insert(maps, new, &overlapped);
+	if (overlapped)
+		dwfl = __maps__detach_libdw_addr_space_dwfl(maps);
 	up_write(maps__lock(maps));
+	libdw__free_dwfl(dwfl);
 	return err;
 }
 
@@ -1513,15 +1597,24 @@ int maps__merge_in(struct maps *kmaps, struct map *new_map)
 	__maps__insert(kmaps, new_map);
 
 	/* Insert mappings after new_map, splitting new_map in the process. */
-	for (unsigned int i = first_after_; i < kmaps__nr_maps; i++)
-		__maps__fixup_overlap_and_insert(kmaps, kmaps_maps_by_address[i]);
+	{
+		bool overlapped = false;
+		void *dwfl = NULL;
+
+		for (unsigned int i = first_after_; i < kmaps__nr_maps; i++)
+			__maps__fixup_overlap_and_insert(kmaps, kmaps_maps_by_address[i],
+							 &overlapped);
 
-	/* Copy the maps from merged into kmaps. */
-	for (unsigned int i = 0; i < kmaps__nr_maps; i++)
-		map__zput(kmaps_maps_by_address[i]);
+		/* Copy the maps from merged into kmaps. */
+		for (unsigned int i = 0; i < kmaps__nr_maps; i++)
+			map__zput(kmaps_maps_by_address[i]);
 
-	free(kmaps_maps_by_address);
-	check_invariants(kmaps);
-	up_write(maps__lock(kmaps));
+		free(kmaps_maps_by_address);
+		check_invariants(kmaps);
+		if (overlapped)
+			dwfl = __maps__detach_libdw_addr_space_dwfl(kmaps);
+		up_write(maps__lock(kmaps));
+		libdw__free_dwfl(dwfl);
+	}
 	return 0;
 }
diff --git a/tools/perf/util/maps.h b/tools/perf/util/maps.h
index 4e6eff244125..82b053b51a83 100644
--- a/tools/perf/util/maps.h
+++ b/tools/perf/util/maps.h
@@ -53,8 +53,8 @@ uint16_t maps__e_machine(const struct maps *maps);
 void maps__set_e_machine(struct maps *maps, uint16_t e_machine);
 #endif
 #ifdef HAVE_LIBDW_SUPPORT
-void *maps__libdw_addr_space_dwfl(const struct maps *maps);
-void maps__set_libdw_addr_space_dwfl(struct maps *maps, void *dwfl);
+void *maps__take_libdw_addr_space_dwfl(struct maps *maps, unsigned int *gen);
+void *maps__put_libdw_addr_space_dwfl(struct maps *maps, void *dwfl, unsigned int gen);
 #endif
 
 size_t maps__fprintf(struct maps *maps, FILE *fp);
diff --git a/tools/perf/util/unwind-libdw.c b/tools/perf/util/unwind-libdw.c
index d49901b1571e..5a6f479666e1 100644
--- a/tools/perf/util/unwind-libdw.c
+++ b/tools/perf/util/unwind-libdw.c
@@ -52,7 +52,17 @@ static int __find_debuginfo(Dwfl_Module *mod __maybe_unused, void **userdata,
 	return -1;
 }
 
-void libdw__invalidate_dwfl(struct maps *maps, void *arg)
+static int put_module_dso(Dwfl_Module *mod __maybe_unused, void **userdata,
+			  const char *name __maybe_unused,
+			  Dwarf_Addr start __maybe_unused,
+			  void *arg __maybe_unused)
+{
+	dso__put(*userdata);
+	*userdata = NULL;
+	return DWARF_CB_OK;
+}
+
+void libdw__free_dwfl(void *arg)
 {
 	struct dwfl_ui_thread_info *dwfl_ui_ti = arg;
 
@@ -60,7 +70,7 @@ void libdw__invalidate_dwfl(struct maps *maps, void *arg)
 		return;
 
 	assert(dwfl_ui_ti->ui == NULL);
-	maps__set_libdw_addr_space_dwfl(maps, NULL);
+	dwfl_getmodules(dwfl_ui_ti->dwfl, put_module_dso, NULL, 0);
 	dwfl_end(dwfl_ui_ti->dwfl);
 	free(dwfl_ui_ti);
 }
@@ -131,9 +141,14 @@ static int __report_module(struct addr_location *al, u64 ip,
 
 	if (mod) {
 		void **userdatap;
+		struct dso *old_dso;
 
 		dwfl_module_info(mod, &userdatap, NULL, NULL, NULL, NULL, NULL, NULL);
-		*userdatap = dso;
+		old_dso = *userdatap;
+		if (!RC_CHK_EQUAL(old_dso, dso)) {
+			dso__put(old_dso);
+			*userdatap = dso__get(dso);
+		}
 	}
 
 	return mod && dwfl_addrmodule(ui->dwfl, ip) == mod ? 0 : -1;
@@ -404,7 +419,8 @@ int libdw__get_entries(unwind_entry_cb_t cb, void *arg,
 	uint32_t e_flags = 0;
 	uint16_t e_machine = thread__e_machine(thread, machine, &e_flags);
 	struct dwfl_ui_thread_info *dwfl_ui_ti;
-	static struct unwind_info *ui;
+	struct unwind_info *ui;
+	unsigned int dwfl_gen = 0;
 	Dwfl *dwfl;
 	Dwarf_Word ip;
 	int err = -EINVAL, i, entries;
@@ -428,7 +444,7 @@ int libdw__get_entries(unwind_entry_cb_t cb, void *arg,
 		.best_effort    = best_effort
 	};
 
-	dwfl_ui_ti = maps__libdw_addr_space_dwfl(maps);
+	dwfl_ui_ti = maps__take_libdw_addr_space_dwfl(maps, &dwfl_gen);
 	if (dwfl_ui_ti) {
 		dwfl = dwfl_ui_ti->dwfl;
 	} else {
@@ -439,15 +455,16 @@ int libdw__get_entries(unwind_entry_cb_t cb, void *arg,
 		}
 
 		dwfl = dwfl_begin(&offline_callbacks);
-		if (!dwfl)
+		if (!dwfl) {
+			free(dwfl_ui_ti);
+			dwfl_ui_ti = NULL;
 			goto out;
+		}
 
 		dwfl_ui_ti->dwfl = dwfl;
-		maps__set_libdw_addr_space_dwfl(maps, dwfl_ui_ti);
 	}
 	assert(dwfl_ui_ti->ui == NULL);
 	assert(dwfl_ui_ti->dwfl == dwfl);
-	assert(dwfl_ui_ti == maps__libdw_addr_space_dwfl(maps));
 	dwfl_ui_ti->ui = ui;
 	ui->dwfl = dwfl;
 
@@ -488,7 +505,11 @@ int libdw__get_entries(unwind_entry_cb_t cb, void *arg,
 	for (i = 0; i < ui->idx; i++)
 		map_symbol__exit(&ui->entries[i].ms);
 
-	dwfl_ui_ti->ui = NULL;
+	if (dwfl_ui_ti) {
+		dwfl_ui_ti->ui = NULL;
+		dwfl_ui_ti = maps__put_libdw_addr_space_dwfl(maps, dwfl_ui_ti, dwfl_gen);
+		libdw__free_dwfl(dwfl_ui_ti);
+	}
 	entries = (int)ui->idx;
 	free(ui);
 	/*
diff --git a/tools/perf/util/unwind-libdw.h b/tools/perf/util/unwind-libdw.h
index 6423bf5a2492..05c1de9450d5 100644
--- a/tools/perf/util/unwind-libdw.h
+++ b/tools/perf/util/unwind-libdw.h
@@ -26,7 +26,7 @@ struct unwind_info {
 	struct unwind_entry	entries[];
 };
 
-void libdw__invalidate_dwfl(struct maps *maps, void *dwfl);
+void libdw__free_dwfl(void *dwfl);
 #endif
 
 #endif /* __PERF_UNWIND_LIBDW_H */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

