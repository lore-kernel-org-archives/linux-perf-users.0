Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292120;
	b=jpAn6s8xuCxy2+C7ahzC28I1HxWBXAjt02S8S+AJunvJ+5rTlUboDPD7rSDkc4V2jL0n
	 cW0aIXw/y+ty8XDn6GIGeOeyhGz9FVAsnjDEtZyo1Zj+12OXQn9kcpSgEzWkyIAKNTNig
	 w7GHepdiKrbFg2y+dKhLqwp9dnpYqr30pWDO4Ch8mXQZhYBJndEooiNPurdhT/WfxMJFq
	 xeNrLIpgVUB93z75YH7P9xeUtPStPc1u1NkhUQGaPfVMRx6r2AAxNxlaCLD0846FSGbQJ
	 NvRMuGJCNJ6KWZ+8yXY1JbZkR2CvV+KFQObam113btSo5VgC27R+bS1TiBsZEQ79xwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LDyhnxgvqKpuj2wSdXyYhPMaKx1aSjsdpGnz4dg8y04=;
	b=LMDEdEy0w03M7yCjHq/DQ/YNqqn+B+kirKJYpdVznoEZ4WG4qfyfODQ/L3KQ0kS5+QG1
	 iar5ZaiXkOkOfGyByhKZuhiJ/TDyPvWKOTLOoKFQfgS5PAK46IhqP56zYvDpJxqM8ekSn
	 6+75a76hko3tMnWBYQ9JWL4M43OOWm61J5hZbEbLyPvEtt62inw0FIV9V20D+wdj18avP
	 rUWUtDYJVWHwaOcYU1f+B5SbtPfggmotJ/VJeHp3JcmI/qepcCekdCrvockU1Ov+TBaiS
	 L0TSyIjobwhuGNhGL5Bm5INUtZQhvZnBX57UgykxjnDo9NcMrwaDBDQh3GbFWPkdU+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PGwI4rwQ;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316F6606A689
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 316F6606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PGwI4rwQ
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so175174eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292118; x=1797896918; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LDyhnxgvqKpuj2wSdXyYhPMaKx1aSjsdpGnz4dg8y04=;
        b=PGwI4rwQU7Y4DimSJs2jpjzhllXI+r7EQyeLsqugx88KtrDESGgeXcusOWTb3TB+ff
         ypldDu2g4FP3OL9kHHKLcx1yjFQIMiCaNjRsQkZEWtVi71LBUtiDXfnQXy6gFk7rfzmw
         MyvUovBkCKjRhUSA8QUl0OCBmY+Ss4sUMfidrRoySMx18INWt2mpKpbnQCp2dxccDPeg
         wfpM+XS+QFwTcz/6g0eDi7bP+cxlVz/T3E7NDeCr7YoBUKrNUEoAdYVj85+t3b8Zu71u
         0E8+ROGBwN4a9wGHlkOdVcjUvlvCTxAyqVa+g4U0lkJT/5qXrNMP/dudEv+pbWgRIOZZ
         /yeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292118; x=1797896918;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDyhnxgvqKpuj2wSdXyYhPMaKx1aSjsdpGnz4dg8y04=;
        b=EZtck5GzQKgM4fVX0wniRWnufIDUrRtf5in8bTBd7UdVlLc7ePD9fXv7ihhbtZ55/i
         GORtKQTX+ZwLkoVx12Lw/v23Et994XrMKA4Qt7JNdnIpc2M2ZEoSV6UA3FLx5Q/MImXf
         AcVYdKvqkoQiozDnnJUl0os702H06GC8GwF+HZGm0yVRDADAqvz/9vXnizbR2h5iXtBP
         BGNKddiBEUugePxPf71OnrBh/CHfVHjBEuKIUauspU23D7zeDHLUiLl67dNSAZqok+OK
         X6AA11nXYHep4uvEiKVXHrDIyCla9alHs1CuIDWG4JGmhYTesdAhik9J1c9F7G0cjoWV
         XxPw==
X-Forwarded-Encrypted: i=1; AL+hErEB1GhdnrF29w1OtbHbjxltXwOYDdevcK0A5bFIyd7X3V0fL5EUqg9yN8dektJo+GIo7cuAPk5MrC+7suLpiCpJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEPigTucd7IdJKTeWHw3qMdIxfHVNltw7lZkBc762Sqn1uZ5sdU
	NseZqU8+mjHGfRiNmrlWTuqQSqojvZ6IklCgSVR2p3VyScLb+D4dpNhGdbfDydIdwjxwrg1v4SD
	8Mx9/evSKHw==
X-Received: from dycmb9-n2.prod.google.com ([2002:a05:693c:20c9:20b0:387:48a0:a074])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1f04:b0:387:44ca:2d6
 with SMTP id 5a478bee46e88-38a40aa15d3mr326615eec.8.1797292117647; Mon, 14
 Dec 2026 15:48:37 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:47 -0800
In-Reply-To: <20261214234747.2858617-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214234747.2858617-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234747.2858617-17-irogers@google.com>
Subject: [PATCH v4 16/16] perf pmu: Rename perf_pmu_alias to perf_pmu_event
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Clarify PMU event naming (distinguishing PMU events from PMU sysfs
alias_name and event alternate names) ahead of layered PMU event and
metric support:

- Rename struct perf_pmu_alias to struct perf_pmu_event and
  perf_pmu_free_alias() / perf_pmu__del_aliases() to
  perf_pmu_event__delete() / perf_pmu__del_events().
- Rename struct perf_pmu fields aliases, sysfs_aliases,
  cpu_json_aliases, sys_json_aliases, cpu_common_json_aliases,
  sysfs_aliases_loaded, and cpu_aliases_added to their *_events*
  equivalents (updating hwmon_pmu.c and tests/pmu-events.c).
- Rename internal pmu.c event helpers and variables uniformly
  (pmu_find_event_by_name(), perf_pmu__new_event(), read_event_info(),
  update_event(), pmu_events_parse(), format_event(),
  pmu_add_cpu_events_table(), pmu_add_sys_events(), etc.), preserving
  unrelated PMU alias_name, struct pmu_event_info::alias, and external
  *_pmu__check_alias().

No functional change.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/pmu-events.c |  14 +-
 tools/perf/util/hwmon_pmu.c   |   4 +-
 tools/perf/util/pmu.c         | 472 +++++++++++++++++-----------------
 tools/perf/util/pmu.h         |  32 +--
 4 files changed, 261 insertions(+), 261 deletions(-)

diff --git a/tools/perf/tests/pmu-events.c b/tools/perf/tests/pmu-events.c
index 743210cd613f..37b6ebb5be78 100644
--- a/tools/perf/tests/pmu-events.c
+++ b/tools/perf/tests/pmu-events.c
@@ -528,9 +528,9 @@ static int __test_core_pmu_event_aliases(const char *pmu_name, int *count)
 	pmu->is_core = true;
 
 	pmu->events_table = table;
-	pmu_add_cpu_aliases_table(pmu, table);
-	pmu->cpu_aliases_added = true;
-	pmu->sysfs_aliases_loaded = true;
+	pmu_add_cpu_events_table(pmu, table);
+	pmu->cpu_events_added = true;
+	pmu->sysfs_events_loaded = true;
 
 	res = pmu_events_table__find_event(table, pmu, "bp_l1_btb_correct", NULL, NULL);
 	if (res != 0) {
@@ -586,10 +586,10 @@ static int __test_uncore_pmu_event_aliases(struct perf_pmu_test_pmu *test_pmu)
 		}
 	}
 	pmu->events_table = events_table;
-	pmu_add_cpu_aliases_table(pmu, events_table);
-	pmu->cpu_aliases_added = true;
-	pmu->sysfs_aliases_loaded = true;
-	pmu_add_sys_aliases(pmu);
+	pmu_add_cpu_events_table(pmu, events_table);
+	pmu->cpu_events_added = true;
+	pmu->sysfs_events_loaded = true;
+	pmu_add_sys_events(pmu);
 
 	/* Count how many aliases we generated */
 	alias_count = perf_pmu__num_events(pmu);
diff --git a/tools/perf/util/hwmon_pmu.c b/tools/perf/util/hwmon_pmu.c
index 1526afa37e87..7e0b9501fb32 100644
--- a/tools/perf/util/hwmon_pmu.c
+++ b/tools/perf/util/hwmon_pmu.c
@@ -242,7 +242,7 @@ static int hwmon_pmu__read_events(struct hwmon_pmu *pmu)
 	struct io_dirent64 *ent;
 	struct io_dir dir;
 
-	if (pmu->pmu.sysfs_aliases_loaded)
+	if (pmu->pmu.sysfs_events_loaded)
 		return 0;
 
 	/* Use openat so that the directory contents are refreshed. */
@@ -339,7 +339,7 @@ static int hwmon_pmu__read_events(struct hwmon_pmu *pmu)
 			free(value);
 		}
 	}
-	pmu->pmu.sysfs_aliases_loaded = true;
+	pmu->pmu.sysfs_events_loaded = true;
 
 err_out:
 	close(dir.dirfd);
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 76169c7ba327..987854bd3537 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -57,10 +57,10 @@ enum event_source {
 };
 
 /**
- * struct perf_pmu_alias - An event either read from sysfs or builtin in
+ * struct perf_pmu_event - An event either read from sysfs or builtin in
  * pmu-events.c, created by parsing the pmu-events json files.
  */
-struct perf_pmu_alias {
+struct perf_pmu_event {
 	/** @name: Name of the event like "mem-loads". */
 	char *name;
 	/** @desc: Optional short description of the event. */
@@ -117,13 +117,13 @@ struct perf_pmu_alias {
 	 * deprecated.
 	 */
 	bool legacy_deprecated_checked;
-	/** @from_sysfs: Was the alias from sysfs or a json event? */
+	/** @from_sysfs: Was the event from sysfs or a json event? */
 	bool from_sysfs;
 	/** @info_loaded: Have the scale, unit and other values been read from disk? */
 	bool info_loaded;
 };
 
-static int pmu_aliases_parse(struct perf_pmu *pmu);
+static int pmu_events_parse(struct perf_pmu *pmu);
 
 static struct perf_pmu_format *perf_pmu__new_format(struct list_head *list, char *name)
 {
@@ -297,7 +297,7 @@ int perf_pmu__convert_scale(const char *scale, char **end, double *sval)
 	return parse_double(scale, end, sval);
 }
 
-static int perf_pmu__parse_scale(struct perf_pmu *pmu, struct perf_pmu_alias *alias)
+static int perf_pmu__parse_scale(struct perf_pmu *pmu, struct perf_pmu_event *event)
 {
 	struct stat st;
 	ssize_t sret;
@@ -309,7 +309,7 @@ static int perf_pmu__parse_scale(struct perf_pmu *pmu, struct perf_pmu_alias *al
 	len = perf_pmu__event_source_devices_scnprintf(path, sizeof(path));
 	if (!len)
 		return 0;
-	scnprintf(path + len, sizeof(path) - len, "%s/events/%s.scale", pmu->name, alias->name);
+	scnprintf(path + len, sizeof(path) - len, "%s/events/%s.scale", pmu->name, event->name);
 
 	fd = open(path, O_RDONLY);
 	if (fd == -1)
@@ -327,13 +327,13 @@ static int perf_pmu__parse_scale(struct perf_pmu *pmu, struct perf_pmu_alias *al
 	else
 		scale[sret] = '\0';
 
-	ret = perf_pmu__convert_scale(scale, NULL, &alias->scale);
+	ret = perf_pmu__convert_scale(scale, NULL, &event->scale);
 error:
 	close(fd);
 	return ret;
 }
 
-static int perf_pmu__parse_unit(struct perf_pmu *pmu, struct perf_pmu_alias *alias)
+static int perf_pmu__parse_unit(struct perf_pmu *pmu, struct perf_pmu_event *event)
 {
 	char path[PATH_MAX];
 	size_t len;
@@ -344,27 +344,27 @@ static int perf_pmu__parse_unit(struct perf_pmu *pmu, struct perf_pmu_alias *ali
 	len = perf_pmu__event_source_devices_scnprintf(path, sizeof(path));
 	if (!len)
 		return 0;
-	scnprintf(path + len, sizeof(path) - len, "%s/events/%s.unit", pmu->name, alias->name);
+	scnprintf(path + len, sizeof(path) - len, "%s/events/%s.unit", pmu->name, event->name);
 
 	fd = open(path, O_RDONLY);
 	if (fd == -1)
 		return -1;
 
-	sret = read(fd, alias->unit, UNIT_MAX_LEN);
+	sret = read(fd, event->unit, UNIT_MAX_LEN);
 	if (sret <= 0)
 		goto error;
 
 	close(fd);
 
-	if (alias->unit[sret - 1] == '\n')
-		alias->unit[sret - 1] = '\0';
+	if (event->unit[sret - 1] == '\n')
+		event->unit[sret - 1] = '\0';
 	else
-		alias->unit[sret] = '\0';
+		event->unit[sret] = '\0';
 
 	return 0;
 error:
 	close(fd);
-	alias->unit[0] = '\0';
+	event->unit[0] = '\0';
 	return -1;
 }
 
@@ -399,64 +399,64 @@ static bool perf_pmu__parse_event_source_bool(const char *pmu_name, const char *
 	return true;
 }
 
-static void perf_pmu__parse_per_pkg(struct perf_pmu *pmu, struct perf_pmu_alias *alias)
+static void perf_pmu__parse_per_pkg(struct perf_pmu *pmu, struct perf_pmu_event *event)
 {
-	alias->per_pkg = perf_pmu__parse_event_source_bool(pmu->name, alias->name, "per-pkg");
+	event->per_pkg = perf_pmu__parse_event_source_bool(pmu->name, event->name, "per-pkg");
 }
 
-static void perf_pmu__parse_snapshot(struct perf_pmu *pmu, struct perf_pmu_alias *alias)
+static void perf_pmu__parse_snapshot(struct perf_pmu *pmu, struct perf_pmu_event *event)
 {
-	alias->snapshot = perf_pmu__parse_event_source_bool(pmu->name, alias->name, "snapshot");
+	event->snapshot = perf_pmu__parse_event_source_bool(pmu->name, event->name, "snapshot");
 }
 
-/* Delete an alias entry. */
-static void perf_pmu_free_alias(struct perf_pmu_alias *alias)
+/* Delete an event entry. */
+static void perf_pmu_event__delete(struct perf_pmu_event *event)
 {
-	if (!alias)
+	if (!event)
 		return;
 
-	zfree(&alias->name);
-	zfree(&alias->desc);
-	zfree(&alias->long_desc);
-	zfree(&alias->topic);
-	zfree(&alias->pmu_name);
-	zfree(&alias->terms);
-	zfree(&alias->legacy_terms);
-	free(alias);
+	zfree(&event->name);
+	zfree(&event->desc);
+	zfree(&event->long_desc);
+	zfree(&event->topic);
+	zfree(&event->pmu_name);
+	zfree(&event->terms);
+	zfree(&event->legacy_terms);
+	free(event);
 }
 
-static void perf_pmu__del_aliases(struct perf_pmu *pmu)
+static void perf_pmu__del_events(struct perf_pmu *pmu)
 {
 	struct hashmap_entry *entry;
 	size_t bkt;
 
-	if (!pmu->aliases)
+	if (!pmu->events)
 		return;
 
-	hashmap__for_each_entry(pmu->aliases, entry, bkt)
-		perf_pmu_free_alias(entry->pvalue);
+	hashmap__for_each_entry(pmu->events, entry, bkt)
+		perf_pmu_event__delete(entry->pvalue);
 
-	hashmap__free(pmu->aliases);
-	pmu->aliases = NULL;
+	hashmap__free(pmu->events);
+	pmu->events = NULL;
 }
 
-static struct perf_pmu_alias *perf_pmu__find_alias(struct perf_pmu *pmu,
+static struct perf_pmu_event *pmu_find_event_by_name(struct perf_pmu *pmu,
 						   const char *name,
 						   bool load)
 {
-	struct perf_pmu_alias *alias;
+	struct perf_pmu_event *event;
 	bool has_sysfs_event;
 	char event_file_name[NAME_MAX + 8];
 
-	if (hashmap__find(pmu->aliases, name, &alias))
-		return alias;
+	if (hashmap__find(pmu->events, name, &event))
+		return event;
 
-	if (!load || pmu->sysfs_aliases_loaded)
+	if (!load || pmu->sysfs_events_loaded)
 		return NULL;
 
 	/*
-	 * Test if alias/event 'name' exists in the PMU's sysfs/events
-	 * directory. If not skip parsing the sysfs aliases. Sysfs event
+	 * Test if event 'name' exists in the PMU's sysfs/events
+	 * directory. If not skip parsing the sysfs events. Sysfs event
 	 * name must be all lower or all upper case.
 	 */
 	scnprintf(event_file_name, sizeof(event_file_name), "events/%s", name);
@@ -471,9 +471,9 @@ static struct perf_pmu_alias *perf_pmu__find_alias(struct perf_pmu *pmu,
 		has_sysfs_event = perf_pmu__file_exists(pmu, event_file_name);
 	}
 	if (has_sysfs_event) {
-		pmu_aliases_parse(pmu);
-		if (hashmap__find(pmu->aliases, name, &alias))
-			return alias;
+		pmu_events_parse(pmu);
+		if (hashmap__find(pmu->events, name, &event))
+			return event;
 	}
 
 	return NULL;
@@ -490,87 +490,87 @@ static bool assign_str(const char *name, const char *field, char **old_str,
 	if (!new_str || !strcasecmp(*old_str, new_str))
 		return false; /* Nothing to update. */
 
-	pr_debug("alias %s differs in field '%s' ('%s' != '%s')\n",
+	pr_debug("event %s differs in field '%s' ('%s' != '%s')\n",
 		name, field, *old_str, new_str);
 	zfree(old_str);
 	*old_str = strdup(new_str);
 	return true;
 }
 
-static void read_alias_info(struct perf_pmu *pmu, struct perf_pmu_alias *alias)
+static void read_event_info(struct perf_pmu *pmu, struct perf_pmu_event *event)
 {
-	if (!alias->from_sysfs || alias->info_loaded)
+	if (!event->from_sysfs || event->info_loaded)
 		return;
 
 	/*
 	 * load unit name and scale if available
 	 */
-	perf_pmu__parse_unit(pmu, alias);
-	perf_pmu__parse_scale(pmu, alias);
-	perf_pmu__parse_per_pkg(pmu, alias);
-	perf_pmu__parse_snapshot(pmu, alias);
+	perf_pmu__parse_unit(pmu, event);
+	perf_pmu__parse_scale(pmu, event);
+	perf_pmu__parse_per_pkg(pmu, event);
+	perf_pmu__parse_snapshot(pmu, event);
 }
 
-struct update_alias_data {
+struct update_event_data {
 	struct perf_pmu *pmu;
-	struct perf_pmu_alias *alias;
+	struct perf_pmu_event *event;
 	bool legacy;
 };
 
-static int update_alias(const struct pmu_event *pe,
+static int update_event(const struct pmu_event *pe,
 			const struct pmu_events_table *table __maybe_unused,
 			void *vdata)
 {
-	struct update_alias_data *data = vdata;
+	struct update_event_data *data = vdata;
 	int ret = 0;
 
-	read_alias_info(data->pmu, data->alias);
-	assign_str(pe->name, "desc", &data->alias->desc, pe->desc);
-	assign_str(pe->name, "long_desc", &data->alias->long_desc, pe->long_desc);
-	assign_str(pe->name, "topic", &data->alias->topic, pe->topic);
-	data->alias->per_pkg = pe->perpkg;
+	read_event_info(data->pmu, data->event);
+	assign_str(pe->name, "desc", &data->event->desc, pe->desc);
+	assign_str(pe->name, "long_desc", &data->event->long_desc, pe->long_desc);
+	assign_str(pe->name, "topic", &data->event->topic, pe->topic);
+	data->event->per_pkg = pe->perpkg;
 	if (pe->event) {
 		if (data->legacy) {
-			zfree(&data->alias->legacy_terms);
-			data->alias->legacy_terms = strdup(pe->event);
+			zfree(&data->event->legacy_terms);
+			data->event->legacy_terms = strdup(pe->event);
 		} else {
-			zfree(&data->alias->terms);
-			data->alias->terms = strdup(pe->event);
+			zfree(&data->event->terms);
+			data->event->terms = strdup(pe->event);
 		}
 	}
 	if (!ret && pe->unit) {
 		char *unit;
 
-		ret = perf_pmu__convert_scale(pe->unit, &unit, &data->alias->scale);
+		ret = perf_pmu__convert_scale(pe->unit, &unit, &data->event->scale);
 		if (!ret)
-			snprintf(data->alias->unit, sizeof(data->alias->unit), "%s", unit);
+			snprintf(data->event->unit, sizeof(data->event->unit), "%s", unit);
 	}
 	if (!ret && pe->retirement_latency_mean) {
 		ret = parse_double(pe->retirement_latency_mean, NULL,
-					      &data->alias->retirement_latency_mean);
+					      &data->event->retirement_latency_mean);
 	}
 	if (!ret && pe->retirement_latency_min) {
 		ret = parse_double(pe->retirement_latency_min, NULL,
-					      &data->alias->retirement_latency_min);
+					      &data->event->retirement_latency_min);
 	}
 	if (!ret && pe->retirement_latency_max) {
 		ret = parse_double(pe->retirement_latency_max, NULL,
-					      &data->alias->retirement_latency_max);
+					      &data->event->retirement_latency_max);
 	}
 	return ret;
 }
 
-static int perf_pmu__new_alias(struct perf_pmu *pmu, const char *name,
+static int perf_pmu__new_event(struct perf_pmu *pmu, const char *name,
 				const char *desc, const char *val, int val_fd,
 			        const struct pmu_event *pe, enum event_source src)
 {
-	struct perf_pmu_alias *alias, *old_alias;
+	struct perf_pmu_event *event, *old_event;
 	int ret = 0;
 	const char *long_desc = NULL, *topic = NULL, *unit = NULL, *pmu_name = NULL;
 	bool deprecated = false, perpkg = false;
 
-	if (perf_pmu__find_alias(pmu, name, /*load=*/ false)) {
-		/* Alias was already created/loaded. */
+	if (pmu_find_event_by_name(pmu, name, /*load=*/ false)) {
+		/* Event was already created/loaded. */
 		return 0;
 	}
 
@@ -584,109 +584,109 @@ static int perf_pmu__new_alias(struct perf_pmu *pmu, const char *name,
 			pmu_name = pe->pmu;
 	}
 
-	alias = zalloc(sizeof(*alias));
-	if (!alias)
+	event = zalloc(sizeof(*event));
+	if (!event)
 		return -ENOMEM;
 
-	alias->scale = 1.0;
-	alias->unit[0] = '\0';
-	alias->per_pkg = perpkg;
-	alias->snapshot = false;
-	alias->deprecated = deprecated;
-	alias->retirement_latency_mean = 0.0;
-	alias->retirement_latency_min = 0.0;
-	alias->retirement_latency_max = 0.0;
+	event->scale = 1.0;
+	event->unit[0] = '\0';
+	event->per_pkg = perpkg;
+	event->snapshot = false;
+	event->deprecated = deprecated;
+	event->retirement_latency_mean = 0.0;
+	event->retirement_latency_min = 0.0;
+	event->retirement_latency_max = 0.0;
 
 	if (!ret && pe && pe->retirement_latency_mean) {
 		ret = parse_double(pe->retirement_latency_mean, NULL,
-				   &alias->retirement_latency_mean);
+				   &event->retirement_latency_mean);
 	}
 	if (!ret && pe && pe->retirement_latency_min) {
 		ret = parse_double(pe->retirement_latency_min, NULL,
-				   &alias->retirement_latency_min);
+				   &event->retirement_latency_min);
 	}
 	if (!ret && pe && pe->retirement_latency_max) {
 		ret = parse_double(pe->retirement_latency_max, NULL,
-				   &alias->retirement_latency_max);
+				   &event->retirement_latency_max);
 	}
 	if (ret) {
-		perf_pmu_free_alias(alias);
+		perf_pmu_event__delete(event);
 		return ret;
 	}
 
 	if (val_fd < 0) {
-		alias->terms = strdup(val);
+		event->terms = strdup(val);
 	} else {
 		char buf[256];
 		struct io io;
 		size_t line_len;
 
 		io__init(&io, val_fd, buf, sizeof(buf));
-		ret = io__getline(&io, &alias->terms, &line_len) < 0 ? -errno : 0;
+		ret = io__getline(&io, &event->terms, &line_len) < 0 ? -errno : 0;
 		if (ret) {
-			pr_err("Failed to read alias %s\n", name);
-			perf_pmu_free_alias(alias);
+			pr_err("Failed to read event %s\n", name);
+			perf_pmu_event__delete(event);
 			return ret;
 		}
-		if (line_len >= 1 && alias->terms[line_len - 1] == '\n')
-			alias->terms[line_len - 1] = '\0';
-	}
-	alias->name = strdup(name);
-	alias->desc = desc ? strdup(desc) : NULL;
-	alias->long_desc = long_desc ? strdup(long_desc) : NULL;
-	alias->topic = topic ? strdup(topic) : NULL;
-	alias->pmu_name = pmu_name ? strdup(pmu_name) : NULL;
+		if (line_len >= 1 && event->terms[line_len - 1] == '\n')
+			event->terms[line_len - 1] = '\0';
+	}
+	event->name = strdup(name);
+	event->desc = desc ? strdup(desc) : NULL;
+	event->long_desc = long_desc ? strdup(long_desc) : NULL;
+	event->topic = topic ? strdup(topic) : NULL;
+	event->pmu_name = pmu_name ? strdup(pmu_name) : NULL;
 	if (unit) {
-		if (perf_pmu__convert_scale(unit, (char **)&unit, &alias->scale) < 0) {
-			perf_pmu_free_alias(alias);
+		if (perf_pmu__convert_scale(unit, (char **)&unit, &event->scale) < 0) {
+			perf_pmu_event__delete(event);
 			return -1;
 		}
-		snprintf(alias->unit, sizeof(alias->unit), "%s", unit);
+		snprintf(event->unit, sizeof(event->unit), "%s", unit);
 	}
 	switch (src) {
 	default:
 	case EVENT_SRC_SYSFS:
-		alias->from_sysfs = true;
+		event->from_sysfs = true;
 		if (pmu->events_table || pmu->is_core) {
 			/* Update an event from sysfs with json data. */
-			struct update_alias_data data = {
+			struct update_event_data data = {
 				.pmu = pmu,
-				.alias = alias,
+				.event = event,
 				.legacy = false,
 			};
 			if ((pmu_events_table__find_event(pmu->events_table, pmu, name,
-							  update_alias, &data) == 0)) {
+							  update_event, &data) == 0)) {
 				/*
 				 * Override sysfs encodings with json encodings
 				 * specific to the cpuid.
 				 */
-				pmu->cpu_common_json_aliases++;
+				pmu->cpu_common_json_events++;
 			}
 			if (pmu->is_core) {
 				/* Add in legacy encodings. */
 				data.legacy = true;
 				if (pmu_events_table__find_event(
 						perf_pmu__default_core_events_table(),
-						pmu, name, update_alias, &data) == 0)
-					pmu->cpu_common_json_aliases++;
+						pmu, name, update_event, &data) == 0)
+					pmu->cpu_common_json_events++;
 			}
 		}
-		pmu->sysfs_aliases++;
+		pmu->sysfs_events++;
 		break;
 	case  EVENT_SRC_CPU_JSON:
-		pmu->cpu_json_aliases++;
+		pmu->cpu_json_events++;
 		break;
 	case  EVENT_SRC_SYS_JSON:
-		pmu->sys_json_aliases++;
+		pmu->sys_json_events++;
 		break;
 
 	}
-	hashmap__set(pmu->aliases, alias->name, alias, /*old_key=*/ NULL, &old_alias);
-	perf_pmu_free_alias(old_alias);
+	hashmap__set(pmu->events, event->name, event, /*old_key=*/ NULL, &old_event);
+	perf_pmu_event__delete(old_event);
 	return 0;
 }
 
-static inline bool pmu_alias_info_file(const char *name)
+static inline bool pmu_event_info_file(const char *name)
 {
 	size_t len;
 
@@ -704,10 +704,10 @@ static inline bool pmu_alias_info_file(const char *name)
 }
 
 /*
- * Reading the pmu event aliases definition, which should be located at:
+ * Reading the pmu event definitions, which should be located at:
  * /sys/bus/event_source/devices/<dev>/events as sysfs group attributes.
  */
-static int __pmu_aliases_parse(struct perf_pmu *pmu, int events_dir_fd)
+static int __pmu_events_parse(struct perf_pmu *pmu, int events_dir_fd)
 {
 	struct io_dirent64 *evt_ent;
 	struct io_dir event_dir;
@@ -722,9 +722,9 @@ static int __pmu_aliases_parse(struct perf_pmu *pmu, int events_dir_fd)
 			continue;
 
 		/*
-		 * skip info files parsed in perf_pmu__new_alias()
+		 * skip info files parsed in perf_pmu__new_event()
 		 */
-		if (pmu_alias_info_file(name))
+		if (pmu_event_info_file(name))
 			continue;
 
 		fd = openat(events_dir_fd, name, O_RDONLY);
@@ -733,24 +733,24 @@ static int __pmu_aliases_parse(struct perf_pmu *pmu, int events_dir_fd)
 			continue;
 		}
 
-		if (perf_pmu__new_alias(pmu, name, /*desc=*/ NULL,
+		if (perf_pmu__new_event(pmu, name, /*desc=*/ NULL,
 					/*val=*/ NULL, fd, /*pe=*/ NULL,
 					EVENT_SRC_SYSFS) < 0)
 			pr_debug("Cannot set up %s\n", name);
 		close(fd);
 	}
 
-	pmu->sysfs_aliases_loaded = true;
+	pmu->sysfs_events_loaded = true;
 	return 0;
 }
 
-static int pmu_aliases_parse(struct perf_pmu *pmu)
+static int pmu_events_parse(struct perf_pmu *pmu)
 {
 	char path[PATH_MAX];
 	size_t len;
 	int events_dir_fd, ret;
 
-	if (pmu->sysfs_aliases_loaded || pmu->from_env)
+	if (pmu->sysfs_events_loaded || pmu->from_env)
 		return 0;
 
 	len = perf_pmu__event_source_devices_scnprintf(path, sizeof(path));
@@ -760,15 +760,15 @@ static int pmu_aliases_parse(struct perf_pmu *pmu)
 
 	events_dir_fd = open(path, O_DIRECTORY);
 	if (events_dir_fd == -1) {
-		pmu->sysfs_aliases_loaded = true;
+		pmu->sysfs_events_loaded = true;
 		return 0;
 	}
-	ret = __pmu_aliases_parse(pmu, events_dir_fd);
+	ret = __pmu_events_parse(pmu, events_dir_fd);
 	close(events_dir_fd);
 	return ret;
 }
 
-static int pmu_aliases_parse_eager(struct perf_pmu *pmu, int sysfs_fd)
+static int pmu_events_parse_eager(struct perf_pmu *pmu, int sysfs_fd)
 {
 	char path[NAME_MAX + 8];
 	int ret, events_dir_fd;
@@ -776,37 +776,37 @@ static int pmu_aliases_parse_eager(struct perf_pmu *pmu, int sysfs_fd)
 	scnprintf(path, sizeof(path), "%s/events", pmu->name);
 	events_dir_fd = openat(sysfs_fd, path, O_DIRECTORY, 0);
 	if (events_dir_fd == -1) {
-		pmu->sysfs_aliases_loaded = true;
+		pmu->sysfs_events_loaded = true;
 		return 0;
 	}
-	ret = __pmu_aliases_parse(pmu, events_dir_fd);
+	ret = __pmu_events_parse(pmu, events_dir_fd);
 	close(events_dir_fd);
 	return ret;
 }
 
-static int pmu_alias_terms(struct perf_pmu_alias *alias, struct list_head *terms)
+static int pmu_event_terms(struct perf_pmu_event *event, struct list_head *terms)
 {
-	struct parse_events_terms alias_terms;
+	struct parse_events_terms event_terms;
 	struct parse_events_term *term;
 	int ret;
 
-	parse_events_terms__init(&alias_terms);
-	ret = parse_events_terms(&alias_terms, alias->terms);
+	parse_events_terms__init(&event_terms);
+	ret = parse_events_terms(&event_terms, event->terms);
 	if (ret) {
 		pr_err("Cannot parse '%s' terms '%s': %d\n",
-		       alias->name, alias->terms, ret);
-		parse_events_terms__exit(&alias_terms);
+		       event->name, event->terms, ret);
+		parse_events_terms__exit(&event_terms);
 		return ret;
 	}
-	list_for_each_entry(term, &alias_terms.terms, list) {
+	list_for_each_entry(term, &event_terms.terms, list) {
 		/*
 		 * Weak terms don't override command line options,
-		 * which we don't want for implicit terms in aliases.
+		 * which we don't want for implicit terms in events.
 		 */
 		term->weak = true;
 	}
-	list_splice_init(&alias_terms.terms, terms);
-	parse_events_terms__exit(&alias_terms);
+	list_splice_init(&event_terms.terms, terms);
+	parse_events_terms__exit(&event_terms);
 	return 0;
 }
 
@@ -1073,13 +1073,13 @@ bool pmu_uncore_identifier_match(const char *compat, const char *id)
 	return match;
 }
 
-static int pmu_add_cpu_aliases_map_callback(const struct pmu_event *pe,
+static int pmu_add_cpu_events_map_callback(const struct pmu_event *pe,
 					const struct pmu_events_table *table __maybe_unused,
 					void *vdata)
 {
 	struct perf_pmu *pmu = vdata;
 
-	perf_pmu__new_alias(pmu, pe->name, pe->desc, pe->event, /*val_fd=*/ -1,
+	perf_pmu__new_event(pmu, pe->name, pe->desc, pe->event, /*val_fd=*/ -1,
 			    pe, EVENT_SRC_CPU_JSON);
 	return 0;
 }
@@ -1088,27 +1088,27 @@ static int pmu_add_cpu_aliases_map_callback(const struct pmu_event *pe,
  * From the pmu_events_table, find the events that correspond to the given
  * PMU and add them to the list 'head'.
  */
-void pmu_add_cpu_aliases_table(struct perf_pmu *pmu, const struct pmu_events_table *table)
+void pmu_add_cpu_events_table(struct perf_pmu *pmu, const struct pmu_events_table *table)
 {
-	pmu_events_table__for_each_event(table, pmu, pmu_add_cpu_aliases_map_callback, pmu);
+	pmu_events_table__for_each_event(table, pmu, pmu_add_cpu_events_map_callback, pmu);
 }
 
-static void pmu_add_cpu_aliases(struct perf_pmu *pmu)
+static void pmu_add_cpu_events(struct perf_pmu *pmu)
 {
 	if (!pmu->events_table && !pmu->is_core)
 		return;
 
-	if (pmu->cpu_aliases_added)
+	if (pmu->cpu_events_added)
 		return;
 
-	pmu_add_cpu_aliases_table(pmu, pmu->events_table);
+	pmu_add_cpu_events_table(pmu, pmu->events_table);
 	if (pmu->is_core)
-		pmu_add_cpu_aliases_table(pmu, perf_pmu__default_core_events_table());
+		pmu_add_cpu_events_table(pmu, perf_pmu__default_core_events_table());
 
-	pmu->cpu_aliases_added = true;
+	pmu->cpu_events_added = true;
 }
 
-static int pmu_add_sys_aliases_iter_fn(const struct pmu_event *pe,
+static int pmu_add_sys_events_iter_fn(const struct pmu_event *pe,
 				       const struct pmu_events_table *table __maybe_unused,
 				       void *vdata)
 {
@@ -1127,7 +1127,7 @@ static int pmu_add_sys_aliases_iter_fn(const struct pmu_event *pe,
 
 	if (pmu_uncore_identifier_match(pe->compat, pmu->id)) {
 		/* Id matched. */
-		perf_pmu__new_alias(pmu,
+		perf_pmu__new_event(pmu,
 				pe->name,
 				pe->desc,
 				pe->event,
@@ -1138,12 +1138,12 @@ static int pmu_add_sys_aliases_iter_fn(const struct pmu_event *pe,
 	return 0;
 }
 
-void pmu_add_sys_aliases(struct perf_pmu *pmu)
+void pmu_add_sys_events(struct perf_pmu *pmu)
 {
 	if (!pmu->id)
 		return;
 
-	pmu_for_each_sys_event(pmu_add_sys_aliases_iter_fn, pmu);
+	pmu_for_each_sys_event(pmu_add_sys_events_iter_fn, pmu);
 }
 
 static char *pmu_find_alias_name(struct perf_pmu *pmu, int dirfd)
@@ -1185,7 +1185,7 @@ perf_pmu__arch_init(struct perf_pmu *pmu)
 }
 
 /* Variant of str_hash that does tolower on each character. */
-static size_t aliases__hash(long key, void *ctx __maybe_unused)
+static size_t events__hash(long key, void *ctx __maybe_unused)
 {
 	const char *s = (const char *)key;
 	size_t h = 0;
@@ -1197,7 +1197,7 @@ static size_t aliases__hash(long key, void *ctx __maybe_unused)
 	return h;
 }
 
-static bool aliases__equal(long key1, long key2, void *ctx __maybe_unused)
+static bool events__equal(long key1, long key2, void *ctx __maybe_unused)
 {
 	return strcasecmp((const char *)key1, (const char *)key2) == 0;
 }
@@ -1206,7 +1206,7 @@ int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name, bool from
 {
 	pmu->type = type;
 	pmu->from_env = from_env;
-	pmu->sysfs_aliases_loaded = from_env;
+	pmu->sysfs_events_loaded = from_env;
 	pmu->caps_initialized = from_env;
 	INIT_LIST_HEAD(&pmu->format);
 	INIT_LIST_HEAD(&pmu->caps);
@@ -1215,8 +1215,8 @@ int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name, bool from
 	if (!pmu->name)
 		return -ENOMEM;
 
-	pmu->aliases = hashmap__new(aliases__hash, aliases__equal, /*ctx=*/ NULL);
-	if (!pmu->aliases)
+	pmu->events = hashmap__new(events__hash, events__equal, /*ctx=*/ NULL);
+	if (!pmu->events)
 		return -ENOMEM;
 
 	return 0;
@@ -1295,18 +1295,18 @@ struct perf_pmu *perf_pmu__lookup(struct list_head *pmus, int dirfd, const char
 	pmu->alias_name = pmu_find_alias_name(pmu, dirfd);
 	pmu->events_table = perf_pmu__find_events_table(pmu);
 	/*
-	 * Load the sys json events/aliases when loading the PMU as each event
+	 * Load the sys json events when loading the PMU as each event
 	 * may have a different compat regular expression. We therefore can't
-	 * know the number of sys json events/aliases without computing the
+	 * know the number of sys json events without computing the
 	 * regular expressions for them all.
 	 */
-	pmu_add_sys_aliases(pmu);
+	pmu_add_sys_events(pmu);
 	list_add_tail(&pmu->list, pmus);
 
 	perf_pmu__arch_init(pmu);
 
 	if (eager_load)
-		pmu_aliases_parse_eager(pmu, dirfd);
+		pmu_events_parse_eager(pmu, dirfd);
 
 	return pmu;
 }
@@ -1330,7 +1330,7 @@ struct perf_pmu *perf_pmu__create_placeholder_core_pmu(struct list_head *core_pm
 	pmu->cpus = cpu_map__online();
 
 	INIT_LIST_HEAD(&pmu->format);
-	pmu->aliases = hashmap__new(aliases__hash, aliases__equal, /*ctx=*/ NULL);
+	pmu->events = hashmap__new(events__hash, events__equal, /*ctx=*/ NULL);
 	INIT_LIST_HEAD(&pmu->caps);
 	list_add_tail(&pmu->list, core_pmus);
 	return pmu;
@@ -1530,7 +1530,7 @@ static int pmu_config_term(const struct perf_pmu *pmu,
 
 	/*
 	 * Hardcoded terms are generally handled in event parsing, which
-	 * traditionally have had to handle not having a PMU. An alias may
+	 * traditionally have had to handle not having a PMU. An event may
 	 * have hard coded config values, optionally apply them below.
 	 */
 	if (parse_events__is_hardcoded_term(term)) {
@@ -1745,10 +1745,10 @@ int perf_pmu__config(struct perf_pmu *pmu, struct perf_event_attr *attr,
 	return perf_pmu__config_terms(pmu, attr, head_terms, zero, apply_hardcoded, err);
 }
 
-static struct perf_pmu_alias *pmu_find_alias(struct perf_pmu *pmu,
+static struct perf_pmu_event *pmu_find_event(struct perf_pmu *pmu,
 					     struct parse_events_term *term)
 {
-	struct perf_pmu_alias *alias;
+	struct perf_pmu_event *event;
 	const char *name;
 
 	if (parse_events__is_hardcoded_term(term))
@@ -1769,64 +1769,64 @@ static struct perf_pmu_alias *pmu_find_alias(struct perf_pmu *pmu,
 		return NULL;
 	}
 
-	alias = perf_pmu__find_alias(pmu, name, /*load=*/ true);
-	if (alias || pmu->cpu_aliases_added)
-		return alias;
+	event = pmu_find_event_by_name(pmu, name, /*load=*/ true);
+	if (event || pmu->cpu_events_added)
+		return event;
 
-	/* Alias doesn't exist, try to get it from the json events. */
+	/* Event doesn't exist, try to get it from the json events. */
 	if ((pmu_events_table__find_event(pmu->events_table, pmu, name,
-					  pmu_add_cpu_aliases_map_callback,
+					  pmu_add_cpu_events_map_callback,
 					  pmu) == 0) ||
 	    (pmu->is_core &&
 	     pmu_events_table__find_event(perf_pmu__default_core_events_table(),
 					  pmu, name,
-					  pmu_add_cpu_aliases_map_callback,
+					  pmu_add_cpu_events_map_callback,
 					  pmu) == 0)) {
-		alias = perf_pmu__find_alias(pmu, name, /*load=*/ false);
+		event = pmu_find_event_by_name(pmu, name, /*load=*/ false);
 	}
-	return alias;
+	return event;
 }
 
 
 static int check_info_data(struct perf_pmu *pmu,
-			   struct perf_pmu_alias *alias,
+			   struct perf_pmu_event *event,
 			   struct perf_pmu_info *info,
 			   struct parse_events_error *err,
 			   int column)
 {
-	read_alias_info(pmu, alias);
+	read_event_info(pmu, event);
 	/*
 	 * Only one term in event definition can
 	 * define unit, scale and snapshot, fail
 	 * if there's more than one.
 	 */
-	if (info->unit && alias->unit[0]) {
+	if (info->unit && event->unit[0]) {
 		parse_events_error__handle(err, column,
 					strdup("Attempt to set event's unit twice"),
 					NULL);
 		return -EINVAL;
 	}
-	if (info->scale && alias->scale) {
+	if (info->scale && event->scale) {
 		parse_events_error__handle(err, column,
 					strdup("Attempt to set event's scale twice"),
 					NULL);
 		return -EINVAL;
 	}
-	if (info->snapshot && alias->snapshot) {
+	if (info->snapshot && event->snapshot) {
 		parse_events_error__handle(err, column,
 					strdup("Attempt to set event snapshot twice"),
 					NULL);
 		return -EINVAL;
 	}
 
-	if (alias->unit[0])
-		info->unit = alias->unit;
+	if (event->unit[0])
+		info->unit = event->unit;
 
-	if (alias->scale)
-		info->scale = alias->scale;
+	if (event->scale)
+		info->scale = event->scale;
 
-	if (alias->snapshot)
-		info->snapshot = alias->snapshot;
+	if (event->snapshot)
+		info->snapshot = event->snapshot;
 
 	return 0;
 }
@@ -1850,15 +1850,15 @@ static int perf_pmu__parse_terms_to_attr(struct perf_pmu *pmu, const char *terms
 }
 
 /*
- * Find alias in the terms list and replace it with the terms
- * defined for the alias
+ * Find event in the terms list and replace it with the terms
+ * defined for the event
  */
 int perf_pmu__check_alias(struct perf_pmu *pmu, struct parse_events_terms *head_terms,
 			  struct perf_pmu_info *info, bool *rewrote_terms,
 			  u64 *alternate_hw_config, struct parse_events_error *err)
 {
 	struct parse_events_term *term, *h;
-	struct perf_pmu_alias *alias;
+	struct perf_pmu_event *event;
 	int ret;
 
 	*rewrote_terms = false;
@@ -1889,10 +1889,10 @@ int perf_pmu__check_alias(struct perf_pmu *pmu, struct parse_events_terms *head_
 		goto out;
 
 	list_for_each_entry_safe(term, h, &head_terms->terms, list) {
-		alias = pmu_find_alias(pmu, term);
-		if (!alias)
+		event = pmu_find_event(pmu, term);
+		if (!event)
 			continue;
-		ret = pmu_alias_terms(alias, &term->list);
+		ret = pmu_event_terms(event, &term->list);
 		if (ret) {
 			parse_events_error__handle(err, term->err_term,
 						strdup("Failed to parse terms"),
@@ -1901,14 +1901,14 @@ int perf_pmu__check_alias(struct perf_pmu *pmu, struct parse_events_terms *head_
 		}
 
 		*rewrote_terms = true;
-		ret = check_info_data(pmu, alias, info, err, term->err_term);
+		ret = check_info_data(pmu, event, info, err, term->err_term);
 		if (ret)
 			return ret;
 
-		if (alias->legacy_terms) {
+		if (event->legacy_terms) {
 			struct perf_event_attr attr = {.config = 0,};
 
-			ret = perf_pmu__parse_terms_to_attr(pmu, alias->legacy_terms, &attr);
+			ret = perf_pmu__parse_terms_to_attr(pmu, event->legacy_terms, &attr);
 			if (ret) {
 				parse_events_error__handle(err, term->err_term,
 							strdup("Error evaluating legacy terms"),
@@ -1919,19 +1919,19 @@ int perf_pmu__check_alias(struct perf_pmu *pmu, struct parse_events_terms *head_
 				*alternate_hw_config = attr.config & PERF_HW_EVENT_MASK;
 		}
 
-		if (alias->per_pkg)
+		if (event->per_pkg)
 			info->per_pkg = true;
 
-		info->retirement_latency_mean = alias->retirement_latency_mean;
-		info->retirement_latency_min = alias->retirement_latency_min;
-		info->retirement_latency_max = alias->retirement_latency_max;
+		info->retirement_latency_mean = event->retirement_latency_mean;
+		info->retirement_latency_min = event->retirement_latency_min;
+		info->retirement_latency_max = event->retirement_latency_max;
 
 		list_del_init(&term->list);
 		parse_events_term__delete(term);
 	}
 out:
 	/*
-	 * if no unit or scale found in aliases, then
+	 * if no unit or scale found in events, then
 	 * set defaults as for evsel
 	 * unit cannot left to NULL
 	 */
@@ -2148,9 +2148,9 @@ bool perf_pmu__have_event(struct perf_pmu *pmu, const char *name)
 		return pmu->from_env ? false : hwmon_pmu__have_event(pmu, name);
 	if (perf_pmu__is_drm(pmu))
 		return pmu->from_env ? false : drm_pmu__have_event(pmu, name);
-	if (perf_pmu__find_alias(pmu, name, /*load=*/ true) != NULL)
+	if (pmu_find_event_by_name(pmu, name, /*load=*/ true) != NULL)
 		return true;
-	if (pmu->cpu_aliases_added || (!pmu->events_table && !pmu->is_core))
+	if (pmu->cpu_events_added || (!pmu->events_table && !pmu->is_core))
 		return false;
 	if (pmu_events_table__find_event(pmu->events_table, pmu, name, NULL, NULL) == 0)
 		return true;
@@ -2170,20 +2170,20 @@ size_t perf_pmu__num_events(struct perf_pmu *pmu)
 	if (perf_pmu__is_drm(pmu))
 		return pmu->from_env ? 0 : drm_pmu__num_events(pmu);
 
-	pmu_aliases_parse(pmu);
-	nr = pmu->sysfs_aliases + pmu->sys_json_aliases;
+	pmu_events_parse(pmu);
+	nr = pmu->sysfs_events + pmu->sys_json_events;
 
-	if (pmu->cpu_aliases_added) {
-		nr += pmu->cpu_json_aliases;
+	if (pmu->cpu_events_added) {
+		nr += pmu->cpu_json_events;
 	} else if (pmu->events_table || pmu->is_core) {
 		nr += pmu_events_table__num_events(pmu->events_table, pmu);
 		if (pmu->is_core) {
 			nr += pmu_events_table__num_events(
 				perf_pmu__default_core_events_table(), pmu);
 		}
-		nr -= pmu->cpu_common_json_aliases;
+		nr -= pmu->cpu_common_json_events;
 	} else {
-		assert(pmu->cpu_json_aliases == 0 && pmu->cpu_common_json_aliases == 0);
+		assert(pmu->cpu_json_events == 0 && pmu->cpu_common_json_events == 0);
 	}
 
 	if (perf_pmu__is_tool(pmu)) {
@@ -2202,8 +2202,8 @@ static int sub_non_neg(int a, int b)
 	return a - b;
 }
 
-static char *format_alias(char *buf, int len, const struct perf_pmu *pmu,
-			  const struct perf_pmu_alias *alias, bool skip_duplicate_pmus)
+static char *format_event(char *buf, int len, const struct perf_pmu *pmu,
+			  const struct perf_pmu_event *event, bool skip_duplicate_pmus)
 {
 	struct parse_events_terms terms;
 	struct parse_events_term *term;
@@ -2212,22 +2212,22 @@ static char *format_alias(char *buf, int len, const struct perf_pmu *pmu,
 						   skip_duplicate_pmus);
 
 	/* Paramemterized events have the parameters shown. */
-	if (!strstr(alias->terms, "=?")) {
+	if (!strstr(event->terms, "=?")) {
 		/* No parameters. */
-		snprintf(buf, len, "%.*s/%s/", (int)pmu_name_len, pmu->name, alias->name);
+		snprintf(buf, len, "%.*s/%s/", (int)pmu_name_len, pmu->name, event->name);
 		return buf;
 	}
 
 	parse_events_terms__init(&terms);
-	ret = parse_events_terms(&terms, alias->terms);
+	ret = parse_events_terms(&terms, event->terms);
 	if (ret) {
 		pr_err("Failure to parse '%s' terms '%s': %d\n",
-			alias->name, alias->terms, ret);
+			event->name, event->terms, ret);
 		parse_events_terms__exit(&terms);
-		scnprintf(buf, len, "%.*s/%s/", (int)pmu_name_len, pmu->name, alias->name);
+		scnprintf(buf, len, "%.*s/%s/", (int)pmu_name_len, pmu->name, event->name);
 		return buf;
 	}
-	used = scnprintf(buf, len, "%.*s/%s", (int)pmu_name_len, pmu->name, alias->name);
+	used = scnprintf(buf, len, "%.*s/%s", (int)pmu_name_len, pmu->name, event->name);
 
 	list_for_each_entry(term, &terms.terms, list) {
 		const char *name = term->config;
@@ -2253,25 +2253,25 @@ static char *format_alias(char *buf, int len, const struct perf_pmu *pmu,
 	return buf;
 }
 
-static bool perf_pmu_alias__check_deprecated(struct perf_pmu *pmu, struct perf_pmu_alias *alias)
+static bool perf_pmu_event__check_deprecated(struct perf_pmu *pmu, struct perf_pmu_event *event)
 {
 	struct perf_event_attr attr = {.config = 0,};
 	const char *check_terms;
 	bool has_legacy_config;
 
-	if (alias->legacy_deprecated_checked)
-		return alias->deprecated;
+	if (event->legacy_deprecated_checked)
+		return event->deprecated;
 
-	alias->legacy_deprecated_checked = true;
-	if (alias->deprecated)
+	event->legacy_deprecated_checked = true;
+	if (event->deprecated)
 		return true;
 
-	check_terms = alias->terms;
+	check_terms = event->terms;
 	has_legacy_config =
 		strstr(check_terms, "legacy-hardware-config=") != NULL ||
 		strstr(check_terms, "legacy-cache-config=") != NULL;
-	if (!has_legacy_config && alias->legacy_terms) {
-		check_terms = alias->legacy_terms;
+	if (!has_legacy_config && event->legacy_terms) {
+		check_terms = event->legacy_terms;
 		has_legacy_config =
 			strstr(check_terms, "legacy-hardware-config=") != NULL ||
 			strstr(check_terms, "legacy-cache-config=") != NULL;
@@ -2281,12 +2281,12 @@ static bool perf_pmu_alias__check_deprecated(struct perf_pmu *pmu, struct perf_p
 
 	if (perf_pmu__parse_terms_to_attr(pmu, check_terms, &attr) != 0) {
 		/* Parsing failed, set as deprecated. */
-		alias->deprecated = true;
+		event->deprecated = true;
 	} else if (attr.type < PERF_TYPE_MAX) {
 		/* Flag unsupported legacy events as deprecated. */
-		alias->deprecated = !is_event_supported(attr.type, attr.config);
+		event->deprecated = !is_event_supported(attr.type, attr.config);
 	}
-	return alias->deprecated;
+	return event->deprecated;
 }
 
 int perf_pmu__for_each_event(struct perf_pmu *pmu, bool skip_duplicate_pmus,
@@ -2309,10 +2309,10 @@ int perf_pmu__for_each_event(struct perf_pmu *pmu, bool skip_duplicate_pmus,
 	if (perf_pmu__is_drm(pmu))
 		return pmu->from_env ? 0 : drm_pmu__for_each_event(pmu, state, cb);
 
-	pmu_aliases_parse(pmu);
-	pmu_add_cpu_aliases(pmu);
-	hashmap__for_each_entry(pmu->aliases, entry, bkt) {
-		struct perf_pmu_alias *event = entry->pvalue;
+	pmu_events_parse(pmu);
+	pmu_add_cpu_events(pmu);
+	hashmap__for_each_entry(pmu->events, entry, bkt) {
+		struct perf_pmu_event *event = entry->pvalue;
 		size_t buf_used, pmu_name_len;
 
 		if (perf_pmu__is_tool(pmu) && tool_pmu__skip_event(event->name))
@@ -2326,7 +2326,7 @@ int perf_pmu__for_each_event(struct perf_pmu *pmu, bool skip_duplicate_pmus,
 			info.name = event->name;
 			buf_used = 0;
 		} else {
-			info.name = format_alias(buf, sizeof(buf), pmu, event,
+			info.name = format_event(buf, sizeof(buf), pmu, event,
 						 skip_duplicate_pmus);
 			if (pmu->is_core) {
 				info.alias = info.name;
@@ -2360,7 +2360,7 @@ int perf_pmu__for_each_event(struct perf_pmu *pmu, bool skip_duplicate_pmus,
 
 		info.str = event->terms;
 		info.topic = event->topic;
-		info.deprecated = perf_pmu_alias__check_deprecated(pmu, event);
+		info.deprecated = perf_pmu_event__check_deprecated(pmu, event);
 		ret = cb(state, &info);
 		if (ret)
 			goto out;
@@ -2829,7 +2829,7 @@ void perf_pmu__delete(struct perf_pmu *pmu)
 	}
 
 	perf_pmu__del_formats(&pmu->format);
-	perf_pmu__del_aliases(pmu);
+	perf_pmu__del_events(pmu);
 	perf_pmu__del_caps(pmu);
 
 	perf_cpu_map__put(pmu->cpus);
@@ -2848,10 +2848,10 @@ const char *perf_pmu__name_from_config(struct perf_pmu *pmu, u64 config)
 	if (!pmu)
 		return NULL;
 
-	pmu_aliases_parse(pmu);
-	pmu_add_cpu_aliases(pmu);
-	hashmap__for_each_entry(pmu->aliases, entry, bkt) {
-		struct perf_pmu_alias *event = entry->pvalue;
+	pmu_events_parse(pmu);
+	pmu_add_cpu_events(pmu);
+	hashmap__for_each_entry(pmu->events, entry, bkt) {
+		struct perf_pmu_event *event = entry->pvalue;
 		struct perf_event_attr attr = {.config = 0,};
 		int ret = perf_pmu__parse_terms_to_attr(pmu, event->terms, &attr);
 
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 7605c3859337..8a169c2845bc 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -140,37 +140,37 @@ struct perf_pmu {
 	 */
 	struct list_head format;
 	/**
-	 * @aliases: List of struct perf_pmu_alias. Each alias corresponds to an
+	 * @events: Hashmap of struct perf_pmu_event. Each entry corresponds to an
 	 * event read from <sysfs>/bus/event_source/devices/<name>/events/ or
 	 * from json events in pmu-events.c.
 	 */
-	struct hashmap *aliases;
+	struct hashmap *events;
 	/**
 	 * @events_table: The events table for json events in pmu-events.c.
 	 */
 	const struct pmu_events_table *events_table;
-	/** @sysfs_aliases: Number of sysfs aliases loaded. */
-	uint32_t sysfs_aliases;
-	/** @cpu_json_aliases: Number of json event aliases loaded specific to the CPUID. */
-	uint32_t cpu_json_aliases;
-	/** @sys_json_aliases: Number of json event aliases loaded matching the PMU's identifier. */
-	uint32_t sys_json_aliases;
+	/** @sysfs_events: Number of sysfs events loaded. */
+	uint32_t sysfs_events;
+	/** @cpu_json_events: Number of json events loaded specific to the CPUID. */
+	uint32_t cpu_json_events;
+	/** @sys_json_events: Number of json events loaded matching the PMU's identifier. */
+	uint32_t sys_json_events;
 	/**
-	 * @cpu_common_json_aliases: Number of json events that overlapped with sysfs when
+	 * @cpu_common_json_events: Number of json events that overlapped with sysfs when
 	 * loading all sysfs events.
 	 */
-	uint32_t cpu_common_json_aliases;
-	/** @sysfs_aliases_loaded: Are sysfs aliases loaded from disk? */
-	bool sysfs_aliases_loaded;
+	uint32_t cpu_common_json_events;
+	/** @sysfs_events_loaded: Are sysfs events loaded from disk? */
+	bool sysfs_events_loaded;
 	/** @from_env: Was the PMU reconstructed from a perf_env header? */
 	bool from_env;
 	/** @pmus: The PMU collection this PMU belongs to. */
 	struct perf_pmus *pmus;
 	/**
-	 * @cpu_aliases_added: Have all json events table entries for the PMU
+	 * @cpu_events_added: Have all json events table entries for the PMU
 	 * been added?
 	 */
-	bool cpu_aliases_added;
+	bool cpu_events_added;
 	/** @caps_initialized: Has the list caps been initialized? */
 	bool caps_initialized;
 	/** @nr_caps: The length of the list caps. */
@@ -268,7 +268,7 @@ typedef int (*pmu_event_callback)(void *state, struct pmu_event_info *info);
 typedef int (*pmu_format_callback)(void *state, const char *name, int config,
 				   const unsigned long *bits);
 
-void pmu_add_sys_aliases(struct perf_pmu *pmu);
+void pmu_add_sys_events(struct perf_pmu *pmu);
 int perf_pmu__config(struct perf_pmu *pmu, struct perf_event_attr *attr,
 		     struct parse_events_terms *head_terms,
 		     bool apply_hardcoded,
@@ -326,7 +326,7 @@ bool perf_pmu__file_exists(const struct perf_pmu *pmu, const char *name);
 int perf_pmu__test(void);
 
 void perf_pmu__arch_init(struct perf_pmu *pmu);
-void pmu_add_cpu_aliases_table(struct perf_pmu *pmu,
+void pmu_add_cpu_events_table(struct perf_pmu *pmu,
 			       const struct pmu_events_table *table);
 
 bool pmu_uncore_identifier_match(const char *compat, const char *id);
-- 
2.56.1.987.g2ec0ab4260-goog

