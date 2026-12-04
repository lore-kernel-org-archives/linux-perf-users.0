Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346644;
	b=miQATZg2N05h5BaeqQ08+Im+BRaZYSWnknauUmS14o+wv3KLeY1BtepBLVa66KMzwSrm
	 UJVi7FktiodIBLrpiMNcAlRe+/UnDEenGULdcZVze748C7bos7p4D3uTN7jW03G/ydEv6
	 xP8dkzVsxRns+gUVxcy0hWd/c2YYFtWtVoivzeAwgTYVft9cgPi6MCDsPxYe1+g94l5Rl
	 /0oyQAZPdq+GjNSZw8hvvHwNnZ3eBoVMDPEGfJ74cwjoSm25AQrvYlQGW6JHvroqIeNor
	 UbzU1PbrB4v3oUHRfz7EUUNJRT+z3TN5HraAkoR5zPFx7nXnA4IghJZZ4T9/xFAYu/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bQ0/7XvWwf4uyeEr5dtY0oaYjPj3wudAE1veHl2aqTw=;
	b=2ViqsFYkbORpBhZ9XkyJrHk/+gzFEHHBZNUIkZpNjkmKvyV06YnhVl4Qe7/MJG0QGZss
	 9FIXRhYCI+mMJT/XNIbP8mgFt1nJs5rniQip0ZJtSyBG/DjbRAqu5fPQgOcwcBFbe+EXM
	 jvRS8Uk1y7J1NPvtVpFGUORDUxItJ+7LqWHhb96cg3DXLZUvrfbOij7d1hf/v+faelJn7
	 giWM9iRi87Q5cnrZwZ4lSGQg7ID3JOYKIjp7uzNxZkcFbBd1QK4P5CaFiw23b8SGOnzTM
	 0kTHhBi0aelBxdprFoxwZo/ojgeRWZamzejHds1WDyIBVz5ZL/AsnsRcFkReJzAjHLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ufz++XQP;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BDF606A688
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6BDF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ufz++XQP
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6f8edf0c859so1556844eaf.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 17:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796346641; x=1796951441; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQ0/7XvWwf4uyeEr5dtY0oaYjPj3wudAE1veHl2aqTw=;
        b=Ufz++XQPE9FnKQqhvDMDNSlJ1nJfl92lyak7HGxfCvo+Tl/vIMg1m2jIHkKceGofER
         SvD8/qzqAVsMeFFV+8gu6Oo458mvsfqzJjf5RORYOWxe3Lkqxxklx78snBhCTxusUv7T
         HC5ITXmQUGYcSQLGsf5IKRFhe6qh3Kem1qe+bKtL+dHF/D+Ac3jxJrP0YHR4pVXFlp/P
         avzG8lEiBb4Pi5H8W8jV/Nlik1dWgCb8pD7VbzQt/inxDde5SZ1MFzGoiAnWBncGmxym
         ZaGdMmt6C5NjZkIJQh21c6QOeYr+xox7okNC7+HdHqDdr1YXgm2yacxtv+V28g/We7xm
         YJFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346641; x=1796951441;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQ0/7XvWwf4uyeEr5dtY0oaYjPj3wudAE1veHl2aqTw=;
        b=1j2qSW4reDatIW/uFrfIamOw8b5C5FQkSxA3effcLIbV7ZkWeRK/YmcrQJzHkJ4k33
         v+ebbKCnUCUMTdRNQQ2xVzqfWq3fbUsMIwYeHrTbOZGaFZP7EGDrcCoo5O5cH7WzXJXF
         T+MwbQ7eIU2ACBBXFD9EgTcHnIWSU7TpDgCLjZjytPL4tYzrdJ99Liu9Itn7Bp+pII/p
         77QwnmZqpGkbXfABXtiHKJRKbzn2m4VUPvd5i5w1tRQyyYonAzyhwYAtt1jPrVxZuJhb
         tH0E71MonzBTcImlbUTihxEcSBnQ2abZFLnH/DHxzofLLKOa2YLOXRoOuByi4QHu5meu
         XHDw==
X-Gm-Message-State: APuU4Z99CyEX1eY/9gf0oAUZ7/i5uW2DtSSsxOTgLvUHU20ceXnZCmjr
	oDjRqQ9pilC17gAIZNKdrlwGbol0dfQDSXIRO86EqShcXVNYQtVTAoJNsYkQipWsebIQUfdnvX2
	ahfr56CGvUQ==
X-Received: from jagk20.prod.google.com ([2002:a05:6638:af54:b0:622:c8fe:5dad])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:188b:b0:71a:ed44:18b
 with SMTP id 006d021491bc7-71bdf4e5283mr3161724eaf.1.1796346641131; Thu, 03
 Dec 2026 17:10:41 -0800 (PST)
Date: Thu,  3 Dec 2026 17:10:21 -0800
In-Reply-To: <20261204011029.1946921-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204011029.1946921-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204011029.1946921-5-irogers@google.com>
Subject: [PATCH v3 04/11] perf pmu-layer: Add openat-based directory layer
 with literal CPUID/symlink lookup
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add the filesystem-backed PMU layer backends (user_dir_layer_ops and
sysfs_layer_ops) in util/pmu-layer.c using openat() and io_dir.

A user or system overlay directory <root> supports both portable
multi-CPU trees (keyed by CPUID or uncore identifier) and host-direct
PMU overrides without requiring a runtime mapfile.csv or regex engine:

  <root>/
  |-- cpus/
  |   |-- GenuineIntel-6-4E -> ../models/x86/skylake
  |   |-- GenuineIntel-6-5E -> ../models/x86/skylake
  |   |-- GenuineIntel-6-8F -> ../models/x86/sapphirerapids
  |   |-- GenuineIntel-6-8F-8/          # stepping-specific override
  |   |   `-- cpu/events/inst_retired.any.desc
  |   `-- 0x00000000410fd490 -> ../models/arm64/arm/neoverse-n2
  |-- sys/
  |   `-- 43401 -> ../models/arm64/arm/cmn
  |-- models/
  |   |-- x86/skylake/
  |   |   |-- cpu/{events,metrics}/...
  |   |   `-- uncore_imc/{events,metrics}/...
  |   `-- arm64/arm/neoverse-n2/
  |       `-- armv8_pmuv3/{events,metrics}/...
  |-- default_core/                     # cross-CPU or host-local core
  |   `-- metrics/my_ipc{,.desc}
  |-- <pmu>/{events,metrics}/...        # host-direct PMU overrides
  `-- metricgroups/<group>.desc

Within each <root>, dir_for_each_scope() probes three scopes in order:

1. CPUID scope (<root>/cpus/<cpuid>/):
   Queries the PMU's CPUID via get_cpuid_allow_env_override() (using
   perf_cpu_map__min(pmu->cpus) so heterogeneous core PMUs such as
   cpu_core and cpu_atom resolve against their own CPU's CPUID, and
   honoring PERF_CPUID). build_cpuid_candidates() probes the exact
   CPUID first, followed by deterministic base CPUIDs stripped of
   stepping or revision fields:
   - '-' or ',' delimited CPUIDs (x86, s390, RISC-V): strips trailing
     fields down to two components, e.g.:
       x86:    GenuineIntel-6-8F-8 -> GenuineIntel-6-8F
       s390:   IBM,8561,703        -> IBM,8561
       RISC-V: 0x489-0x8000000000000007-0x1 -> 0x489-0x8000000000000007
   - ARM64 64-bit hex MIDR (0x + 16 hex digits): masks Variant[23:20]
     and Revision[3:0] to zero, e.g.:
       0x00000000411fd493 -> 0x00000000410fd490
   - PowerPC 32-bit hex PVR (0x + 8 hex digits): masks Revision[15:0]
     to zero, e.g.:
       0x00800200 -> 0x00800000

   Each <root> stops at the first matching cpus/<candidate> directory
   so a stepping directory (such as cpus/GenuineIntel-6-8F-8/) does
   not merge coarser model events from cpus/GenuineIntel-6-8F/ in the
   same <root>, while unset sidecars and unoverridden events still fall
   through to subsequent directories in pmu-events.dir, inbuilt JSON,
   and sysfs. Because openat() traverses POSIX symlinks in the kernel
   VFS, multiple CPUIDs sharing a microarchitecture can symlink to a
   single canonical models/<arch>/<model>/ directory.

2. System/uncore identifier scope (<root>/sys/<id>/):
   Probes pmu->id read from /sys/bus/event_source/devices/<pmu>/identifier
   (supporting literal directories or POSIX symlinks).

3. Host-direct scope (<root>/):
   Probes PMU subdirectories directly under <root>/ plus
   <root>/metricgroups/<group>.desc.

Within each matched scope, dir_for_each_pmu_subdir() checks the exact
PMU name (e.g. cpu, cpu_core, uncore_imc_0), pmu->alias_name,
default_core for core PMUs, and suffix-stripped uncore prefixes (e.g.
uncore_imc matching uncore_imc_0).

Also parse extended event sidecars (.unit, .scale, .scale-unit,
.per-pkg, .snapshot, .desc, .long-desc, .topic, .compat, .deprecated,
.legacy-terms, and .retire-lat-{mean,min,max}), metric sidecars
(<pmu>/metrics/*), and metricgroup descriptions with %2F escaping for
'/' in names, and register PMU_LAYER_SYSFS between
PMU_LAYER_BUILTIN_CPU and PMU_LAYER_BUILTIN_COMMON so single-event
sysfs lookups resolve lazily via openat() without readdir().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmu-layer.c | 1480 ++++++++++++++++++++++++++++++++++-
 tools/perf/util/pmu-layer.h |   40 +
 tools/perf/util/pmu.c       |    1 +
 tools/perf/util/pmu.h       |    6 +
 4 files changed, 1520 insertions(+), 7 deletions(-)

diff --git a/tools/perf/util/pmu-layer.c b/tools/perf/util/pmu-layer.c
index 8552291f899a..d4fb8c64f617 100644
--- a/tools/perf/util/pmu-layer.c
+++ b/tools/perf/util/pmu-layer.c
@@ -1,23 +1,39 @@
 // SPDX-License-Identifier: GPL-2.0
+#include <ctype.h>
+#include <dirent.h>
 #include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
 #include <stdbool.h>
 #include <stddef.h>
+#include <stdint.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
 #include <strings.h>
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <unistd.h>
+#include <api/fs/fs.h>
+#include <api/io.h>
+#include <api/io_dir.h>
 #include <linux/compiler.h>
 #include <linux/err.h>
+#include <linux/string.h>
 #include <linux/zalloc.h>
+#include "cpumap.h"
 #include "debug.h"
 #include "hashmap.h"
+#include "header.h"
 #include "pmu.h"
+#include "pmus.h"
 #include "pmu-layer.h"
 #include "pmu-events/pmu-events.h"
 
 static struct pmu_layer *pmu_layers;
 static size_t nr_pmu_layers;
 static bool pmu_layers_initialized;
+static int active_sysfs_override_fd = -1;
 
 static struct perf_pmu_alias *pmu_layer_alloc_alias(const char *name)
 {
@@ -265,12 +281,40 @@ struct builtin_find_event_ctx {
 	bool is_common;
 };
 
+static bool pmu_layer_alias_is_empty(const struct perf_pmu_alias *alias)
+{
+	return !alias->terms && !alias->legacy_terms &&
+	       !alias->desc && !alias->long_desc && !alias->topic &&
+	       !alias->pmu_name && !alias->compat && !alias->has_scale &&
+	       !alias->has_unit && !alias->has_per_pkg &&
+	       !alias->has_snapshot && !alias->has_deprecated &&
+	       !alias->has_retire_lat_mean && !alias->has_retire_lat_min &&
+	       !alias->has_retire_lat_max;
+}
+
+static void pmu_layer_canon_alias_name(struct perf_pmu_alias *alias,
+				       const char *canon)
+{
+	char *dup_name;
+
+	if (!canon || !canon[0] || !pmu_layer_alias_is_empty(alias) ||
+	    !strcmp(alias->name, canon))
+		return;
+
+	dup_name = strdup(canon);
+	if (dup_name) {
+		free(alias->name);
+		alias->name = dup_name;
+	}
+}
+
 static int builtin_find_event_cb(const struct pmu_event *pe,
 				 const struct pmu_events_table *table __maybe_unused,
 				 void *vdata)
 {
 	struct builtin_find_event_ctx *ctx = vdata;
 
+	pmu_layer_canon_alias_name(ctx->alias, pe->name);
 	return pmu_layer_merge_pe(ctx->alias, pe, ctx->is_common);
 }
 
@@ -289,6 +333,7 @@ static int builtin_find_sys_event_cb(const struct pmu_event *pe,
 		return 0;
 	if (!pmu_uncore_identifier_match(pe->compat, ctx->pmu->id))
 		return 0;
+	pmu_layer_canon_alias_name(ctx->alias, pe->name);
 	ret = pmu_layer_merge_pe(ctx->alias, pe, /*is_common=*/false);
 	return ret ? ret : 1;
 }
@@ -852,6 +897,1391 @@ static const struct pmu_layer_ops builtin_common_layer_ops = {
 	.load_metricgroup = builtin_common_load_metricgroup,
 };
 
+int pmu_layer__encode_filename(const char *name, char *buf, size_t size)
+{
+	size_t out = 0;
+
+	if (!name || size == 0)
+		return -EINVAL;
+
+	for (size_t i = 0; name[i] != '\0'; i++) {
+		if (name[i] == '/') {
+			if (out + 3 >= size)
+				return -ENAMETOOLONG;
+			buf[out++] = '%';
+			buf[out++] = '2';
+			buf[out++] = 'F';
+		} else {
+			if (out + 1 >= size)
+				return -ENAMETOOLONG;
+			buf[out++] = name[i];
+		}
+	}
+	buf[out] = '\0';
+	return 0;
+}
+
+int pmu_layer__decode_filename(const char *encoded, size_t len,
+			       char *buf, size_t size)
+{
+	size_t out = 0;
+
+	if (!encoded || size == 0)
+		return -EINVAL;
+
+	for (size_t i = 0; i < len; i++) {
+		if (i + 2 < len && encoded[i] == '%' && encoded[i + 1] == '2' &&
+		    (encoded[i + 2] == 'F' || encoded[i + 2] == 'f')) {
+			if (out + 1 >= size)
+				return -ENAMETOOLONG;
+			buf[out++] = '/';
+			i += 2;
+		} else {
+			if (out + 1 >= size)
+				return -ENAMETOOLONG;
+			buf[out++] = encoded[i];
+		}
+	}
+	buf[out] = '\0';
+	return 0;
+}
+
+static int dir_read_fd(int fd, bool single_read, char **out_str)
+{
+	char stack_buf[4096];
+	char *buf = NULL;
+	size_t cap, len = 0;
+	ssize_t n;
+	int ret = 0;
+
+	do {
+		n = read(fd, stack_buf, sizeof(stack_buf));
+	} while (n < 0 && errno == EINTR);
+
+	if (n < 0) {
+		ret = -errno;
+		close(fd);
+		return ret;
+	}
+
+	len = (size_t)n;
+	if (n == 0 || (single_read && len < sizeof(stack_buf))) {
+		close(fd);
+		if (len > 0 && stack_buf[len - 1] == '\n') {
+			len--;
+			if (len > 0 && stack_buf[len - 1] == '\r')
+				len--;
+		}
+		buf = malloc(len + 1);
+		if (!buf)
+			return -ENOMEM;
+		if (len > 0)
+			memcpy(buf, stack_buf, len);
+		buf[len] = '\0';
+		*out_str = buf;
+		return 0;
+	}
+
+	cap = len < sizeof(stack_buf) ? len + 256 : sizeof(stack_buf) * 2;
+	buf = malloc(cap);
+	if (!buf) {
+		close(fd);
+		return -ENOMEM;
+	}
+	memcpy(buf, stack_buf, len);
+
+	for (;;) {
+		if (len + 1 >= cap) {
+			char *next;
+
+			cap *= 2;
+			next = realloc(buf, cap);
+			if (!next) {
+				free(buf);
+				close(fd);
+				return -ENOMEM;
+			}
+			buf = next;
+		}
+		n = read(fd, buf + len, cap - len - 1);
+		if (n < 0) {
+			if (errno == EINTR)
+				continue;
+			ret = -errno;
+			free(buf);
+			close(fd);
+			return ret;
+		}
+		if (n == 0)
+			break;
+		len += (size_t)n;
+	}
+	close(fd);
+
+	if (len > 0 && buf[len - 1] == '\n') {
+		len--;
+		if (len > 0 && buf[len - 1] == '\r')
+			len--;
+	}
+	buf[len] = '\0';
+	*out_str = buf;
+	return 0;
+}
+
+static int dir_read_file_at_mode(int dirfd, const char *filename,
+				 bool single_read, char **out_str)
+{
+	int fd = openat(dirfd, filename, O_RDONLY);
+
+	if (fd < 0)
+		return -errno;
+	return dir_read_fd(fd, single_read, out_str);
+}
+
+static int dir_read_file_at(int dirfd, const char *filename, char **out_str)
+{
+	return dir_read_file_at_mode(dirfd, filename, /*single_read=*/false, out_str);
+}
+
+static int parse_bool_str(char *str, bool *out_val)
+{
+	size_t len = strlen(str);
+
+	while (len > 0 && isspace((unsigned char)str[len - 1]))
+		str[--len] = '\0';
+
+	if (!strcmp(str, "1") || !strcasecmp(str, "true") || !strcasecmp(str, "yes")) {
+		*out_val = true;
+		return 0;
+	}
+	if (!strcmp(str, "0") || !strcasecmp(str, "false") || !strcasecmp(str, "no")) {
+		*out_val = false;
+		return 0;
+	}
+	return -EINVAL;
+}
+
+static int dir_apply_event_file(int events_fd, const char *filename,
+				enum pmu_event_file_kind kind,
+				const char *pmu_dir_name,
+				bool is_sysfs,
+				struct perf_pmu_alias *alias,
+				bool *matched)
+{
+	char *val = NULL;
+	bool bval;
+	int r = -ENOENT;
+
+	switch (kind) {
+	case PMU_EVENT_FILE_BASE:
+		if (!alias->terms) {
+			r = dir_read_file_at_mode(events_fd, filename, is_sysfs, &val);
+			if (r == 0) {
+				alias->terms = val;
+				if (is_sysfs) {
+					alias->from_sysfs = true;
+					alias->info_loaded = true;
+				}
+			}
+		}
+		break;
+	case PMU_EVENT_FILE_LEGACY_TERMS:
+		if (!alias->legacy_terms) {
+			r = dir_read_file_at(events_fd, filename, &val);
+			if (r == 0)
+				alias->legacy_terms = val;
+		}
+		break;
+	case PMU_EVENT_FILE_UNIT:
+		if (!alias->has_unit) {
+			r = dir_read_file_at_mode(events_fd, filename, is_sysfs, &val);
+			if (r == 0) {
+				snprintf(alias->unit, sizeof(alias->unit), "%s", val);
+				alias->has_unit = true;
+				free(val);
+			}
+		}
+		break;
+	case PMU_EVENT_FILE_SCALE:
+		if (!alias->has_scale) {
+			r = dir_read_file_at_mode(events_fd, filename, is_sysfs, &val);
+			if (r == 0) {
+				if (perf_pmu__convert_scale(val, NULL, &alias->scale) == 0)
+					alias->has_scale = true;
+				free(val);
+			}
+		}
+		break;
+	case PMU_EVENT_FILE_SCALE_UNIT:
+		if (!alias->has_scale || !alias->has_unit) {
+			r = dir_read_file_at(events_fd, filename, &val);
+			if (r == 0) {
+				char *unit_str = NULL;
+				double sval = 1.0;
+
+				if (perf_pmu__convert_scale(val, &unit_str, &sval) == 0) {
+					if (!alias->has_scale) {
+						alias->scale = sval;
+						alias->has_scale = true;
+					}
+					if (!alias->has_unit && unit_str) {
+						snprintf(alias->unit, sizeof(alias->unit),
+							 "%s", unit_str);
+						alias->has_unit = true;
+					}
+				}
+				free(val);
+			}
+		}
+		break;
+	case PMU_EVENT_FILE_PER_PKG:
+		if (!alias->has_per_pkg) {
+			r = dir_read_file_at_mode(events_fd, filename, is_sysfs, &val);
+			if (r == 0) {
+				if (parse_bool_str(val, &bval) == 0) {
+					alias->per_pkg = bval;
+					alias->has_per_pkg = true;
+				}
+				free(val);
+			}
+		}
+		break;
+	case PMU_EVENT_FILE_SNAPSHOT:
+		if (!alias->has_snapshot) {
+			r = dir_read_file_at_mode(events_fd, filename, is_sysfs, &val);
+			if (r == 0) {
+				if (parse_bool_str(val, &bval) == 0) {
+					alias->snapshot = bval;
+					alias->has_snapshot = true;
+				}
+				free(val);
+			}
+		}
+		break;
+	case PMU_EVENT_FILE_DEPRECATED:
+		if (!alias->has_deprecated) {
+			r = dir_read_file_at(events_fd, filename, &val);
+			if (r == 0) {
+				if (parse_bool_str(val, &bval) == 0) {
+					alias->deprecated = bval;
+					alias->has_deprecated = true;
+				}
+				free(val);
+			}
+		}
+		break;
+	case PMU_EVENT_FILE_DESC:
+		if (!alias->desc) {
+			r = dir_read_file_at(events_fd, filename, &val);
+			if (r == 0)
+				alias->desc = val;
+		}
+		break;
+	case PMU_EVENT_FILE_LONG_DESC:
+		if (!alias->long_desc) {
+			r = dir_read_file_at(events_fd, filename, &val);
+			if (r == 0)
+				alias->long_desc = val;
+		}
+		break;
+	case PMU_EVENT_FILE_TOPIC:
+		if (!alias->topic) {
+			r = dir_read_file_at(events_fd, filename, &val);
+			if (r == 0)
+				alias->topic = val;
+		}
+		break;
+	case PMU_EVENT_FILE_COMPAT:
+		if (!alias->compat) {
+			r = dir_read_file_at(events_fd, filename, &val);
+			if (r == 0)
+				alias->compat = val;
+		}
+		break;
+	case PMU_EVENT_FILE_RETIRE_LAT_MEAN:
+		if (!alias->has_retire_lat_mean) {
+			r = dir_read_file_at(events_fd, filename, &val);
+			if (r == 0) {
+				if (perf_pmu__convert_scale(val, NULL,
+							    &alias->retirement_latency_mean) == 0)
+					alias->has_retire_lat_mean = true;
+				free(val);
+			}
+		}
+		break;
+	case PMU_EVENT_FILE_RETIRE_LAT_MIN:
+		if (!alias->has_retire_lat_min) {
+			r = dir_read_file_at(events_fd, filename, &val);
+			if (r == 0) {
+				if (perf_pmu__convert_scale(val, NULL,
+							    &alias->retirement_latency_min) == 0)
+					alias->has_retire_lat_min = true;
+				free(val);
+			}
+		}
+		break;
+	case PMU_EVENT_FILE_RETIRE_LAT_MAX:
+		if (!alias->has_retire_lat_max) {
+			r = dir_read_file_at(events_fd, filename, &val);
+			if (r == 0) {
+				if (perf_pmu__convert_scale(val, NULL,
+							    &alias->retirement_latency_max) == 0)
+					alias->has_retire_lat_max = true;
+				free(val);
+			}
+		}
+		break;
+	default:
+		break;
+	}
+
+	if (r == 0) {
+		if (matched)
+			*matched = true;
+		if (!is_sysfs && !alias->pmu_name && pmu_dir_name &&
+		    strcmp(pmu_dir_name, "default_core") != 0) {
+			alias->pmu_name = strdup(pmu_dir_name);
+			if (!alias->pmu_name)
+				return -ENOMEM;
+		}
+	}
+	return r == -ENOMEM ? -ENOMEM : 0;
+}
+
+static int parse_aggr_mode_str(const char *str, enum aggr_mode_class *out)
+{
+	if (!strcasecmp(str, "PerChip") || !strcmp(str, "1")) {
+		*out = PerChip;
+		return 0;
+	}
+	if (!strcasecmp(str, "PerCore") || !strcmp(str, "2")) {
+		*out = PerCore;
+		return 0;
+	}
+	return -EINVAL;
+}
+
+static int parse_constraint_str(const char *str, enum metric_event_groups *out)
+{
+	if (!strcasecmp(str, "GROUP_EVENTS") || !strcmp(str, "0")) {
+		*out = MetricGroupEvents;
+		return 0;
+	}
+	if (!strcasecmp(str, "NO_GROUP_EVENTS") || !strcmp(str, "1")) {
+		*out = MetricNoGroupEvents;
+		return 0;
+	}
+	if (!strcasecmp(str, "NO_GROUP_EVENTS_NMI") ||
+	    !strcasecmp(str, "NO_NMI_WATCHDOG") || !strcmp(str, "2")) {
+		*out = MetricNoGroupEventsNmi;
+		return 0;
+	}
+	if (!strcasecmp(str, "NO_GROUP_EVENTS_SMT") || !strcmp(str, "3")) {
+		*out = MetricNoGroupEventsSmt;
+		return 0;
+	}
+	if (!strcasecmp(str, "NO_THRESHOLD_AND_NMI") || !strcmp(str, "4")) {
+		*out = MetricNoGroupEventsThresholdAndNmi;
+		return 0;
+	}
+	return -EINVAL;
+}
+
+static int dir_apply_metric_file(int metrics_fd, const char *filename,
+				 enum pmu_metric_file_kind kind,
+				 const char *pmu_dir_name,
+				 struct perf_pmu_metric *metric,
+				 bool *matched)
+{
+	char *val = NULL;
+	bool bval;
+	int r = -ENOENT;
+
+	switch (kind) {
+	case PMU_METRIC_FILE_BASE:
+		if (!metric->metric_expr) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0)
+				metric->metric_expr = val;
+		} else if (faccessat(metrics_fd, filename, F_OK, 0) == 0) {
+			r = 0;
+		}
+		break;
+	case PMU_METRIC_FILE_SCALE_UNIT:
+		if (!metric->unit) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0)
+				metric->unit = val;
+		}
+		break;
+	case PMU_METRIC_FILE_DESC:
+		if (!metric->desc) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0)
+				metric->desc = val;
+		}
+		break;
+	case PMU_METRIC_FILE_LONG_DESC:
+		if (!metric->long_desc) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0)
+				metric->long_desc = val;
+		}
+		break;
+	case PMU_METRIC_FILE_GROUP:
+		if (!metric->metric_group) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0)
+				metric->metric_group = val;
+		}
+		break;
+	case PMU_METRIC_FILE_NO_GROUP:
+		if (!metric->metricgroup_no_group) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0)
+				metric->metricgroup_no_group = val;
+		}
+		break;
+	case PMU_METRIC_FILE_DEFAULT_GROUP:
+		if (!metric->default_metricgroup_name) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0)
+				metric->default_metricgroup_name = val;
+		}
+		break;
+	case PMU_METRIC_FILE_THRESHOLD:
+		if (!metric->metric_threshold) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0)
+				metric->metric_threshold = val;
+		}
+		break;
+	case PMU_METRIC_FILE_COMPAT:
+		if (!metric->compat) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0)
+				metric->compat = val;
+		}
+		break;
+	case PMU_METRIC_FILE_AGGR_MODE:
+		if (!metric->has_aggr_mode) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0) {
+				if (parse_aggr_mode_str(val, &metric->aggr_mode) == 0)
+					metric->has_aggr_mode = true;
+				free(val);
+			}
+		}
+		break;
+	case PMU_METRIC_FILE_CONSTRAINT:
+		if (!metric->has_event_grouping) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0) {
+				if (parse_constraint_str(val, &metric->event_grouping) == 0)
+					metric->has_event_grouping = true;
+				free(val);
+			}
+		}
+		break;
+	case PMU_METRIC_FILE_SHOW_EVENTS:
+		if (!metric->has_default_show_events) {
+			r = dir_read_file_at(metrics_fd, filename, &val);
+			if (r == 0) {
+				if (parse_bool_str(val, &bval) == 0) {
+					metric->default_show_events = bval;
+					metric->has_default_show_events = true;
+				}
+				free(val);
+			}
+		}
+		break;
+	default:
+		break;
+	}
+
+	if (r == 0) {
+		if (matched)
+			*matched = true;
+		if (!metric->pmu && pmu_dir_name) {
+			metric->pmu = strdup(pmu_dir_name);
+			if (!metric->pmu)
+				return -ENOMEM;
+		}
+	}
+	return r == -ENOMEM ? -ENOMEM : 0;
+}
+
+static size_t build_cpuid_candidates(const char *cpuid,
+				     char candidates[][128],
+				     size_t max_candidates)
+{
+	size_t n = 0, len;
+
+	if (!cpuid || !cpuid[0] || max_candidates == 0)
+		return 0;
+
+	len = strlen(cpuid);
+	if (len >= sizeof(candidates[0]))
+		return 0;
+
+	snprintf(candidates[n++], sizeof(candidates[0]), "%s", cpuid);
+
+	if (strchr(cpuid, '-') || strchr(cpuid, ',')) {
+		char sep = strchr(cpuid, '-') ? '-' : ',';
+		char work[128];
+
+		snprintf(work, sizeof(work), "%s", cpuid);
+		while (n < max_candidates) {
+			char *last = strrchr(work, sep);
+
+			if (!last || last == work || !strchr(work, sep) ||
+			    strchr(work, sep) == last)
+				break;
+			*last = '\0';
+			snprintf(candidates[n++], sizeof(candidates[0]), "%s", work);
+		}
+	} else if (!strncmp(cpuid, "0x", 2) || !strncmp(cpuid, "0X", 2)) {
+		char *end = NULL;
+		unsigned long long val = strtoull(cpuid, &end, 16);
+
+		if (end && *end == '\0' && n < max_candidates) {
+			if (len == 18) {
+				/* ARM64 MIDR: zero Variant[23:20] and Revision[3:0]. */
+				unsigned long long masked = val & ~0x00f0000fULL;
+
+				if (masked != val)
+					snprintf(candidates[n++], sizeof(candidates[0]),
+						 "0x%016llx", masked);
+			} else if (len == 10) {
+				/* PowerPC PVR: zero Revision[15:0]. */
+				unsigned long long masked = val & ~0xffffULL;
+
+				if (masked != val)
+					snprintf(candidates[n++], sizeof(candidates[0]),
+						 "0x%08llx", masked);
+			}
+		}
+	}
+	return n;
+}
+
+static const char *pmu_layer_get_cpuid(struct perf_pmu *pmu, char **owned_out)
+{
+	const char *env_cpuid = getenv("PERF_CPUID");
+
+	*owned_out = NULL;
+	if (env_cpuid && env_cpuid[0])
+		return env_cpuid;
+
+	if (!pmu) {
+		*owned_out = get_cpuid_str((struct perf_cpu){ -1 });
+		return *owned_out;
+	}
+
+	if (!pmu->cpuid_loaded) {
+		struct perf_cpu cpu = perf_cpu_map__min(pmu->cpus);
+
+		pmu->cpuid = get_cpuid_str(cpu);
+		if (!pmu->cpuid)
+			pmu->cpuid = get_cpuid_str((struct perf_cpu){ -1 });
+		pmu->cpuid_loaded = true;
+	}
+	return pmu->cpuid;
+}
+
+typedef int (*dir_scope_cb)(int scope_fd, struct perf_pmu *pmu, void *ctx);
+
+static int dir_for_each_scope(const struct pmu_layer *layer,
+			      struct perf_pmu *pmu,
+			      dir_scope_cb cb, void *ctx)
+{
+	int root_fd, cpus_fd, ret = 0;
+
+	if (!layer->root_path || !layer->root_path[0])
+		return 0;
+
+	root_fd = open(layer->root_path, O_RDONLY | O_DIRECTORY);
+	if (root_fd < 0)
+		return 0;
+
+	/* 1. Exact and deterministic base CPUID scopes under <root>/cpus/. */
+	cpus_fd = openat(root_fd, "cpus", O_RDONLY | O_DIRECTORY);
+	if (cpus_fd >= 0) {
+		char *owned_cpuid = NULL;
+		const char *cpuid = pmu_layer_get_cpuid(pmu, &owned_cpuid);
+
+		if (cpuid) {
+			char cands[6][128];
+			size_t nr_cands = build_cpuid_candidates(cpuid, cands,
+								 ARRAY_SIZE(cands));
+
+			for (size_t i = 0; i < nr_cands; i++) {
+				int scope_fd = openat(cpus_fd, cands[i],
+						      O_RDONLY | O_DIRECTORY);
+
+				if (scope_fd < 0)
+					continue;
+				ret = cb(scope_fd, pmu, ctx);
+				close(scope_fd);
+				break;
+			}
+		}
+		free(owned_cpuid);
+		close(cpus_fd);
+		if (ret) {
+			close(root_fd);
+			return ret;
+		}
+	}
+
+	/* 2. Uncore/system PMU identifier scope under <root>/sys/<pmu->id>/. */
+	if (pmu && pmu->id && pmu->id[0]) {
+		int sys_fd = openat(root_fd, "sys", O_RDONLY | O_DIRECTORY);
+
+		if (sys_fd >= 0) {
+			int scope_fd = openat(sys_fd, pmu->id, O_RDONLY | O_DIRECTORY);
+
+			if (scope_fd >= 0) {
+				ret = cb(scope_fd, pmu, ctx);
+				close(scope_fd);
+			}
+			close(sys_fd);
+			if (ret) {
+				close(root_fd);
+				return ret;
+			}
+		}
+	}
+
+	/* 3. Host-direct layout directly under <root>/. */
+	ret = cb(root_fd, pmu, ctx);
+	close(root_fd);
+	return ret;
+}
+
+typedef int (*dir_pmu_cb)(int pmu_fd, const char *pmu_dir_name,
+			  struct perf_pmu *pmu, void *ctx);
+
+static bool seen_pmu_dir(const char *seen[], size_t nr_seen, const char *name)
+{
+	for (size_t i = 0; i < nr_seen; i++) {
+		if (!strcmp(seen[i], name))
+			return true;
+	}
+	return false;
+}
+
+static int dir_for_each_pmu_subdir(int scope_fd, struct perf_pmu *pmu,
+				   dir_pmu_cb cb, void *ctx)
+{
+	const char *cands[4];
+	char no_suffix[MAX_PMU_NAME_LEN];
+	size_t nr_cands = 0;
+	int ret = 0;
+
+	if (pmu->name && pmu->name[0])
+		cands[nr_cands++] = pmu->name;
+
+	if (pmu->alias_name && pmu->alias_name[0] &&
+	    !seen_pmu_dir(cands, nr_cands, pmu->alias_name))
+		cands[nr_cands++] = pmu->alias_name;
+
+	if (pmu->is_core && !seen_pmu_dir(cands, nr_cands, "default_core"))
+		cands[nr_cands++] = "default_core";
+
+	if (pmu->is_uncore && pmu->name) {
+		size_t base_len = pmu_name_len_no_suffix(pmu->name);
+
+		if (base_len > 0 && base_len < sizeof(no_suffix) &&
+		    base_len != strlen(pmu->name)) {
+			memcpy(no_suffix, pmu->name, base_len);
+			no_suffix[base_len] = '\0';
+			if (!seen_pmu_dir(cands, nr_cands, no_suffix))
+				cands[nr_cands++] = no_suffix;
+		}
+	}
+
+	for (size_t i = 0; i < nr_cands; i++) {
+		int pmu_fd = openat(scope_fd, cands[i], O_RDONLY | O_DIRECTORY);
+
+		if (pmu_fd < 0)
+			continue;
+		ret = cb(pmu_fd, cands[i], pmu, ctx);
+		close(pmu_fd);
+		if (ret)
+			return ret;
+	}
+
+	if (pmu->is_uncore) {
+		int dup_fd = dup(scope_fd);
+
+		if (dup_fd >= 0) {
+			struct io_dir dir;
+			struct io_dirent64 *dent;
+
+			io_dir__init(&dir, dup_fd);
+			while ((dent = io_dir__readdir(&dir)) != NULL) {
+				int pmu_fd;
+
+				if (dent->d_name[0] == '.' ||
+				    seen_pmu_dir(cands, nr_cands, dent->d_name) ||
+				    !strcmp(dent->d_name, "cpus") ||
+				    !strcmp(dent->d_name, "sys") ||
+				    !strcmp(dent->d_name, "models") ||
+				    !strcmp(dent->d_name, "metricgroups"))
+					continue;
+				if (!perf_pmu__name_wildcard_match(pmu, dent->d_name))
+					continue;
+				pmu_fd = openat(scope_fd, dent->d_name,
+						O_RDONLY | O_DIRECTORY);
+				if (pmu_fd < 0)
+					continue;
+				ret = cb(pmu_fd, dent->d_name, pmu, ctx);
+				close(pmu_fd);
+				if (ret)
+					break;
+			}
+			close(dup_fd);
+		}
+	}
+
+	return ret;
+}
+
+static int dir_scan_events_fd(int events_fd, const char *pmu_dir_name,
+			      bool is_sysfs, struct perf_pmu *pmu)
+{
+	int dup_fd = dup(events_fd);
+	struct io_dir dir;
+	struct io_dirent64 *dent;
+	int ret = 0;
+
+	if (dup_fd < 0)
+		return -errno;
+
+	io_dir__init(&dir, dup_fd);
+	while ((dent = io_dir__readdir(&dir)) != NULL) {
+		size_t base_len = 0;
+		enum pmu_event_file_kind kind;
+		char decoded[NAME_MAX];
+		struct perf_pmu_alias *alias;
+
+		if (dent->d_name[0] == '.')
+			continue;
+
+		kind = pmu_event_file_kind(dent->d_name, &base_len);
+		if (base_len == 0 ||
+		    pmu_layer__decode_filename(dent->d_name, base_len,
+					       decoded, sizeof(decoded)) != 0)
+			continue;
+
+		alias = pmu_layer_get_or_create_alias(pmu, decoded);
+		if (!alias) {
+			ret = -ENOMEM;
+			break;
+		}
+		if (alias->resolved && active_sysfs_override_fd < 0)
+			continue;
+
+		ret = dir_apply_event_file(events_fd, dent->d_name, kind,
+					   pmu_dir_name, is_sysfs, alias, NULL);
+		if (ret)
+			break;
+	}
+	close(dup_fd);
+	return ret;
+}
+
+static int dir_scan_metrics_fd(int metrics_fd, const char *pmu_dir_name,
+			       struct perf_pmu *pmu)
+{
+	int dup_fd = dup(metrics_fd);
+	struct io_dir dir;
+	struct io_dirent64 *dent;
+	int ret = 0;
+
+	if (dup_fd < 0)
+		return -errno;
+
+	io_dir__init(&dir, dup_fd);
+	while ((dent = io_dir__readdir(&dir)) != NULL) {
+		size_t base_len = 0;
+		enum pmu_metric_file_kind kind;
+		char decoded[NAME_MAX];
+		struct perf_pmu_metric *metric;
+
+		if (dent->d_name[0] == '.')
+			continue;
+
+		kind = pmu_metric_file_kind(dent->d_name, &base_len);
+		if (base_len == 0 ||
+		    pmu_layer__decode_filename(dent->d_name, base_len,
+					       decoded, sizeof(decoded)) != 0)
+			continue;
+
+		metric = pmu_layer_get_or_create_metric(pmu, decoded);
+		if (!metric) {
+			ret = -ENOMEM;
+			break;
+		}
+
+		ret = dir_apply_metric_file(metrics_fd, dent->d_name, kind,
+					    pmu_dir_name, metric, NULL);
+		if (ret)
+			break;
+	}
+	close(dup_fd);
+	return ret;
+}
+
+struct dir_find_event_ctx {
+	const char *name;
+	struct perf_pmu_alias *alias;
+};
+
+static int dir_probe_user_event_base(int events_fd, const char *enc_base,
+				     const char *canon_name,
+				     const char *pmu_dir_name,
+				     struct perf_pmu_alias *alias,
+				     bool *matched_out)
+{
+	static const struct {
+		const char *suffix;
+		enum pmu_event_file_kind kind;
+	} probes[] = {
+		{ "",			PMU_EVENT_FILE_BASE },
+		{ ".legacy-terms",	PMU_EVENT_FILE_LEGACY_TERMS },
+		{ ".unit",		PMU_EVENT_FILE_UNIT },
+		{ ".scale",		PMU_EVENT_FILE_SCALE },
+		{ ".scale-unit",	PMU_EVENT_FILE_SCALE_UNIT },
+		{ ".per-pkg",		PMU_EVENT_FILE_PER_PKG },
+		{ ".snapshot",		PMU_EVENT_FILE_SNAPSHOT },
+		{ ".desc",		PMU_EVENT_FILE_DESC },
+		{ ".long-desc",		PMU_EVENT_FILE_LONG_DESC },
+		{ ".topic",		PMU_EVENT_FILE_TOPIC },
+		{ ".compat",		PMU_EVENT_FILE_COMPAT },
+		{ ".deprecated",	PMU_EVENT_FILE_DEPRECATED },
+		{ ".retire-lat-mean",	PMU_EVENT_FILE_RETIRE_LAT_MEAN },
+		{ ".retire-lat-min",	PMU_EVENT_FILE_RETIRE_LAT_MIN },
+		{ ".retire-lat-max",	PMU_EVENT_FILE_RETIRE_LAT_MAX },
+	};
+	char filename[NAME_MAX + 32];
+	bool was_empty = pmu_layer_alias_is_empty(alias);
+	bool matched_any = false;
+
+	for (size_t i = 0; i < ARRAY_SIZE(probes); i++) {
+		bool matched = false;
+		int ret;
+
+		snprintf(filename, sizeof(filename), "%s%s", enc_base, probes[i].suffix);
+		ret = dir_apply_event_file(events_fd, filename, probes[i].kind,
+					   pmu_dir_name, /*is_sysfs=*/false,
+					   alias, &matched);
+		if (ret)
+			return ret;
+		if (matched)
+			matched_any = true;
+	}
+
+	if (was_empty && matched_any && canon_name && strcmp(alias->name, canon_name) != 0) {
+		char *dup_name = strdup(canon_name);
+
+		if (!dup_name)
+			return -ENOMEM;
+		free(alias->name);
+		alias->name = dup_name;
+	}
+	if (matched_out)
+		*matched_out = matched_any;
+	return 0;
+}
+
+static int user_dir_find_event_pmu_cb(int pmu_fd, const char *pmu_dir_name,
+				      struct perf_pmu *pmu __maybe_unused,
+				      void *vctx)
+{
+	struct dir_find_event_ctx *ctx = vctx;
+	char lower[NAME_MAX], upper[NAME_MAX];
+	char enc_exact[NAME_MAX], enc_lower[NAME_MAX], enc_upper[NAME_MAX];
+	const char *enc_cands[3], *raw_cands[3];
+	size_t nr_cands = 0, len = strlen(ctx->name);
+	const char *pmu_label;
+	int events_fd;
+
+	if (len == 0 || len >= NAME_MAX || ctx->name[0] == '.' ||
+	    pmu_event_file_kind(ctx->name, NULL) != PMU_EVENT_FILE_BASE)
+		return 0;
+
+	events_fd = openat(pmu_fd, "events", O_RDONLY | O_DIRECTORY);
+	if (events_fd < 0)
+		return 0;
+
+	for (size_t i = 0; i < len; i++) {
+		lower[i] = tolower((unsigned char)ctx->name[i]);
+		upper[i] = toupper((unsigned char)ctx->name[i]);
+	}
+	lower[len] = '\0';
+	upper[len] = '\0';
+
+	if (pmu_layer__encode_filename(ctx->name, enc_exact, sizeof(enc_exact)) == 0) {
+		enc_cands[nr_cands] = enc_exact;
+		raw_cands[nr_cands++] = ctx->name;
+	}
+	if (strcmp(lower, ctx->name) != 0 &&
+	    pmu_layer__encode_filename(lower, enc_lower, sizeof(enc_lower)) == 0) {
+		enc_cands[nr_cands] = enc_lower;
+		raw_cands[nr_cands++] = lower;
+	}
+	if (strcmp(upper, ctx->name) != 0 && strcmp(upper, lower) != 0 &&
+	    pmu_layer__encode_filename(upper, enc_upper, sizeof(enc_upper)) == 0) {
+		enc_cands[nr_cands] = enc_upper;
+		raw_cands[nr_cands++] = upper;
+	}
+
+	pmu_label = !strcmp(pmu_dir_name, "default_core") ? NULL : pmu_dir_name;
+
+	for (size_t i = 0; i < nr_cands; i++) {
+		bool matched = false;
+		int ret = dir_probe_user_event_base(events_fd, enc_cands[i], raw_cands[i],
+						    pmu_label, ctx->alias, &matched);
+		if (ret) {
+			close(events_fd);
+			return ret;
+		}
+		if (matched)
+			break;
+	}
+
+	close(events_fd);
+	return 0;
+}
+
+static int user_dir_find_event_scope_cb(int scope_fd, struct perf_pmu *pmu, void *vctx)
+{
+	return dir_for_each_pmu_subdir(scope_fd, pmu, user_dir_find_event_pmu_cb, vctx);
+}
+
+static int user_dir_find_event(const struct pmu_layer *layer,
+			       struct perf_pmu *pmu, const char *name,
+			       struct perf_pmu_alias *alias)
+{
+	struct dir_find_event_ctx ctx = {
+		.name = name,
+		.alias = alias,
+	};
+	int ret = dir_for_each_scope(layer, pmu, user_dir_find_event_scope_cb, &ctx);
+
+	return ret < 0 ? ret : 0;
+}
+
+static int user_dir_for_each_event_pmu_cb(int pmu_fd, const char *pmu_dir_name,
+					  struct perf_pmu *pmu, void *vctx __maybe_unused)
+{
+	const char *pmu_label;
+	int events_fd, ret;
+
+	events_fd = openat(pmu_fd, "events", O_RDONLY | O_DIRECTORY);
+	if (events_fd < 0)
+		return 0;
+
+	pmu_label = !strcmp(pmu_dir_name, "default_core") ? NULL : pmu_dir_name;
+	ret = dir_scan_events_fd(events_fd, pmu_label, /*is_sysfs=*/false, pmu);
+	close(events_fd);
+	return ret;
+}
+
+static int user_dir_for_each_event_scope_cb(int scope_fd, struct perf_pmu *pmu, void *vctx)
+{
+	return dir_for_each_pmu_subdir(scope_fd, pmu, user_dir_for_each_event_pmu_cb, vctx);
+}
+
+static int user_dir_for_each_event(const struct pmu_layer *layer,
+				   struct perf_pmu *pmu)
+{
+	return dir_for_each_scope(layer, pmu, user_dir_for_each_event_scope_cb, NULL);
+}
+
+struct dir_find_metric_ctx {
+	const char *name;
+	struct perf_pmu_metric *metric;
+};
+
+static int user_dir_find_metric_pmu_cb(int pmu_fd, const char *pmu_dir_name,
+				       struct perf_pmu *pmu __maybe_unused,
+				       void *vctx)
+{
+	static const struct {
+		const char *suffix;
+		enum pmu_metric_file_kind kind;
+	} probes[] = {
+		{ "",			PMU_METRIC_FILE_BASE },
+		{ ".scale-unit",	PMU_METRIC_FILE_SCALE_UNIT },
+		{ ".desc",		PMU_METRIC_FILE_DESC },
+		{ ".long-desc",		PMU_METRIC_FILE_LONG_DESC },
+		{ ".group",		PMU_METRIC_FILE_GROUP },
+		{ ".no-group",		PMU_METRIC_FILE_NO_GROUP },
+		{ ".default-group",	PMU_METRIC_FILE_DEFAULT_GROUP },
+		{ ".threshold",		PMU_METRIC_FILE_THRESHOLD },
+		{ ".compat",		PMU_METRIC_FILE_COMPAT },
+		{ ".aggr-mode",		PMU_METRIC_FILE_AGGR_MODE },
+		{ ".constraint",	PMU_METRIC_FILE_CONSTRAINT },
+		{ ".show-events",	PMU_METRIC_FILE_SHOW_EVENTS },
+	};
+	struct dir_find_metric_ctx *ctx = vctx;
+	char enc_name[NAME_MAX];
+	char filename[NAME_MAX + 32];
+	int metrics_fd;
+
+	if (!ctx->name[0] || ctx->name[0] == '.' ||
+	    pmu_metric_file_kind(ctx->name, NULL) != PMU_METRIC_FILE_BASE ||
+	    pmu_layer__encode_filename(ctx->name, enc_name, sizeof(enc_name)) != 0)
+		return 0;
+
+	metrics_fd = openat(pmu_fd, "metrics", O_RDONLY | O_DIRECTORY);
+	if (metrics_fd < 0)
+		return 0;
+
+	for (size_t i = 0; i < ARRAY_SIZE(probes); i++) {
+		int ret;
+
+		snprintf(filename, sizeof(filename), "%s%s", enc_name, probes[i].suffix);
+		ret = dir_apply_metric_file(metrics_fd, filename, probes[i].kind,
+					    pmu_dir_name, ctx->metric, NULL);
+		if (ret) {
+			close(metrics_fd);
+			return ret;
+		}
+	}
+
+	close(metrics_fd);
+	return 0;
+}
+
+static int user_dir_find_metric_scope_cb(int scope_fd, struct perf_pmu *pmu, void *vctx)
+{
+	return dir_for_each_pmu_subdir(scope_fd, pmu, user_dir_find_metric_pmu_cb, vctx);
+}
+
+static int user_dir_find_metric(const struct pmu_layer *layer,
+				struct perf_pmu *pmu, const char *name,
+				struct perf_pmu_metric *metric)
+{
+	struct dir_find_metric_ctx ctx = {
+		.name = name,
+		.metric = metric,
+	};
+	int ret = dir_for_each_scope(layer, pmu, user_dir_find_metric_scope_cb, &ctx);
+
+	return ret < 0 ? ret : 0;
+}
+
+static int user_dir_for_each_metric_pmu_cb(int pmu_fd, const char *pmu_dir_name,
+					   struct perf_pmu *pmu,
+					   void *vctx __maybe_unused)
+{
+	int metrics_fd, ret;
+
+	metrics_fd = openat(pmu_fd, "metrics", O_RDONLY | O_DIRECTORY);
+	if (metrics_fd < 0)
+		return 0;
+
+	ret = dir_scan_metrics_fd(metrics_fd, pmu_dir_name, pmu);
+	close(metrics_fd);
+	return ret;
+}
+
+static int user_dir_for_each_metric_scope_cb(int scope_fd, struct perf_pmu *pmu, void *vctx)
+{
+	return dir_for_each_pmu_subdir(scope_fd, pmu, user_dir_for_each_metric_pmu_cb, vctx);
+}
+
+static int user_dir_for_each_metric(const struct pmu_layer *layer,
+				    struct perf_pmu *pmu)
+{
+	return dir_for_each_scope(layer, pmu, user_dir_for_each_metric_scope_cb, NULL);
+}
+
+struct dir_metricgroup_ctx {
+	const char *group;
+	struct perf_pmu_metricgroup *mg;
+};
+
+static int dir_probe_metricgroups_fd(int mg_fd, const char *enc_group,
+				     struct perf_pmu_metricgroup *mg)
+{
+	char filename[NAME_MAX + 16];
+	char *val = NULL;
+
+	snprintf(filename, sizeof(filename), "%s.desc", enc_group);
+	if (dir_read_file_at(mg_fd, filename, &val) == 0) {
+		mg->desc = val;
+		return 1;
+	}
+	return 0;
+}
+
+static int user_dir_metricgroup_pmu_cb(int pmu_fd, const char *pmu_dir_name __maybe_unused,
+				       struct perf_pmu *pmu __maybe_unused, void *vctx)
+{
+	struct dir_metricgroup_ctx *ctx = vctx;
+	char enc_group[NAME_MAX];
+	int mg_fd, ret = 0;
+
+	if (pmu_layer__encode_filename(ctx->group, enc_group, sizeof(enc_group)) != 0)
+		return 0;
+
+	mg_fd = openat(pmu_fd, "metricgroups", O_RDONLY | O_DIRECTORY);
+	if (mg_fd < 0)
+		return 0;
+
+	ret = dir_probe_metricgroups_fd(mg_fd, enc_group, ctx->mg);
+	close(mg_fd);
+	return ret;
+}
+
+static int user_dir_metricgroup_scope_cb(int scope_fd, struct perf_pmu *pmu, void *vctx)
+{
+	struct dir_metricgroup_ctx *ctx = vctx;
+	char enc_group[NAME_MAX];
+	int mg_fd, ret = 0;
+
+	if (pmu_layer__encode_filename(ctx->group, enc_group, sizeof(enc_group)) != 0)
+		return 0;
+
+	mg_fd = openat(scope_fd, "metricgroups", O_RDONLY | O_DIRECTORY);
+	if (mg_fd >= 0) {
+		ret = dir_probe_metricgroups_fd(mg_fd, enc_group, ctx->mg);
+		close(mg_fd);
+		if (ret)
+			return ret;
+	}
+	if (pmu)
+		return dir_for_each_pmu_subdir(scope_fd, pmu,
+					       user_dir_metricgroup_pmu_cb, vctx);
+	return 0;
+}
+
+static int user_dir_load_metricgroup(const struct pmu_layer *layer,
+				     struct perf_pmu *pmu,
+				     const char *group,
+				     struct perf_pmu_metricgroup *mg)
+{
+	struct dir_metricgroup_ctx ctx = {
+		.group = group,
+		.mg = mg,
+	};
+	int ret;
+
+	if (mg->desc)
+		return 0;
+
+	ret = dir_for_each_scope(layer, pmu, user_dir_metricgroup_scope_cb, &ctx);
+	return ret < 0 ? ret : 0;
+}
+
+static const struct pmu_layer_ops __maybe_unused user_dir_layer_ops = {
+	.find_event = user_dir_find_event,
+	.for_each_event = user_dir_for_each_event,
+	.find_metric = user_dir_find_metric,
+	.for_each_metric = user_dir_for_each_metric,
+	.load_metricgroup = user_dir_load_metricgroup,
+};
+
+static int sysfs_open_events_dir(struct perf_pmu *pmu)
+{
+	char path[PATH_MAX];
+	size_t len;
+
+	if (active_sysfs_override_fd >= 0) {
+		scnprintf(path, sizeof(path), "%s/events", pmu->name);
+		return openat(active_sysfs_override_fd, path, O_RDONLY | O_DIRECTORY);
+	}
+
+	if (pmu->sysfs_aliases_loaded)
+		return -1;
+
+	len = perf_pmu__event_source_devices_scnprintf(path, sizeof(path));
+	if (!len)
+		return -1;
+	scnprintf(path + len, sizeof(path) - len, "%s/events", pmu->name);
+	return open(path, O_RDONLY | O_DIRECTORY);
+}
+
+static int sysfs_apply_found_event(int fd, int dirfd,
+				   const char *base_path,
+				   const char *cand,
+				   struct perf_pmu_alias *alias)
+{
+	static const struct {
+		const char *suffix;
+		enum pmu_event_file_kind kind;
+	} sysfs_sidecars[] = {
+		{ ".unit",	PMU_EVENT_FILE_UNIT },
+		{ ".scale",	PMU_EVENT_FILE_SCALE },
+		{ ".per-pkg",	PMU_EVENT_FILE_PER_PKG },
+		{ ".snapshot",	PMU_EVENT_FILE_SNAPSHOT },
+	};
+	char filename[PATH_MAX];
+	char *val = NULL;
+	int ret;
+
+	if (!alias->terms) {
+		ret = dir_read_fd(fd, /*single_read=*/true, &val);
+		if (ret == -EISDIR)
+			return -EISDIR;
+		if (ret == -ENOMEM)
+			return -ENOMEM;
+		if (ret)
+			return 0;
+	} else {
+		struct stat st;
+
+		if (fstat(fd, &st) < 0 || S_ISDIR(st.st_mode)) {
+			close(fd);
+			return -EISDIR;
+		}
+		close(fd);
+	}
+
+	pmu_layer_canon_alias_name(alias, cand);
+	if (val)
+		alias->terms = val;
+	alias->from_sysfs = true;
+	alias->info_loaded = true;
+
+	for (size_t j = 0; j < ARRAY_SIZE(sysfs_sidecars); j++) {
+		int n = snprintf(filename, sizeof(filename), "%s%s",
+				 base_path, sysfs_sidecars[j].suffix);
+
+		if (n < 0 || (size_t)n >= sizeof(filename))
+			continue;
+		ret = dir_apply_event_file(dirfd, filename,
+					   sysfs_sidecars[j].kind, NULL,
+					   /*is_sysfs=*/true, alias, NULL);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+static int sysfs_layer_find_event(const struct pmu_layer *layer __maybe_unused,
+				  struct perf_pmu *pmu, const char *name,
+				  struct perf_pmu_alias *alias)
+{
+	char lower[NAME_MAX], upper[NAME_MAX];
+	char dir_path[PATH_MAX], event_path[PATH_MAX];
+	const char *cands[3];
+	size_t nr_cands = 0, len = strlen(name), dir_len;
+
+	if (active_sysfs_override_fd < 0 &&
+	    (pmu->sysfs_aliases_loaded || pmu->eager_sysfs_loaded))
+		return 0;
+
+	if (len == 0 || len >= NAME_MAX || name[0] == '.' || strchr(name, '/') ||
+	    pmu_event_file_kind(name, NULL) != PMU_EVENT_FILE_BASE)
+		return 0;
+
+	cands[nr_cands++] = name;
+	for (size_t i = 0; i < len; i++) {
+		lower[i] = tolower((unsigned char)name[i]);
+		upper[i] = toupper((unsigned char)name[i]);
+	}
+	lower[len] = '\0';
+	upper[len] = '\0';
+
+	if (strcmp(lower, name) != 0)
+		cands[nr_cands++] = lower;
+	if (strcmp(upper, name) != 0 && strcmp(upper, lower) != 0)
+		cands[nr_cands++] = upper;
+
+	if (active_sysfs_override_fd >= 0) {
+		int events_fd = sysfs_open_events_dir(pmu);
+		int ret = 0;
+
+		if (events_fd < 0)
+			return 0;
+
+		for (size_t i = 0; i < nr_cands; i++) {
+			int fd = openat(events_fd, cands[i], O_RDONLY);
+
+			if (fd < 0)
+				continue;
+			ret = sysfs_apply_found_event(fd, events_fd, cands[i],
+						      cands[i], alias);
+			if (ret == -EISDIR) {
+				ret = 0;
+				continue;
+			}
+			break;
+		}
+
+		close(events_fd);
+		return ret;
+	}
+
+	dir_len = perf_pmu__event_source_devices_scnprintf(dir_path, sizeof(dir_path));
+	if (!dir_len)
+		return 0;
+	scnprintf(dir_path + dir_len, sizeof(dir_path) - dir_len, "%s/events", pmu->name);
+
+	for (size_t i = 0; i < nr_cands; i++) {
+		int n = snprintf(event_path, sizeof(event_path), "%s/%s",
+				 dir_path, cands[i]);
+		int fd, ret;
+
+		if (n < 0 || (size_t)n >= sizeof(event_path))
+			continue;
+
+		fd = open(event_path, O_RDONLY);
+		if (fd < 0) {
+			if ((errno == ENOENT || errno == ENOTDIR) &&
+			    !pmu->sysfs_events_dir_checked) {
+				pmu->sysfs_events_dir_checked = true;
+				if (access(dir_path, F_OK) < 0) {
+					if (errno == ENOENT || errno == ENOTDIR)
+						pmu->sysfs_aliases_loaded = true;
+					return 0;
+				}
+			}
+			continue;
+		}
+		pmu->sysfs_events_dir_checked = true;
+		ret = sysfs_apply_found_event(fd, AT_FDCWD, event_path,
+					      cands[i], alias);
+		if (ret == -EISDIR)
+			continue;
+		return ret;
+	}
+
+	return 0;
+}
+
+static int sysfs_layer_for_each_event(const struct pmu_layer *layer __maybe_unused,
+				      struct perf_pmu *pmu)
+{
+	int events_fd, ret;
+
+	if (pmu->eager_sysfs_loaded && active_sysfs_override_fd < 0)
+		return 0;
+
+	events_fd = sysfs_open_events_dir(pmu);
+	if (events_fd < 0) {
+		pmu->sysfs_aliases_loaded = true;
+		return 0;
+	}
+
+	ret = dir_scan_events_fd(events_fd, NULL, /*is_sysfs=*/true, pmu);
+	close(events_fd);
+	if (!ret)
+		pmu->sysfs_aliases_loaded = true;
+	return ret;
+}
+
+static const struct pmu_layer_ops sysfs_layer_ops = {
+	.find_event = sysfs_layer_find_event,
+	.for_each_event = sysfs_layer_for_each_event,
+};
+
 static int pmu_layers_append(enum pmu_layer_kind kind,
 			     const struct pmu_layer_ops *ops,
 			     const char *root_path)
@@ -899,6 +2329,10 @@ static int pmu_layers_ensure_init(void)
 	if (ret)
 		goto err;
 
+	ret = pmu_layers_append(PMU_LAYER_SYSFS, &sysfs_layer_ops, NULL);
+	if (ret)
+		goto err;
+
 	ret = pmu_layers_append(PMU_LAYER_BUILTIN_COMMON, &builtin_common_layer_ops, NULL);
 	if (ret)
 		goto err;
@@ -960,7 +2394,8 @@ struct perf_pmu_alias *pmu_layer__find_event(struct perf_pmu *pmu,
 	if (hashmap__find(pmu->aliases, name, &alias))
 		return alias->terms ? alias : NULL;
 
-	if (pmu->aliases_loaded)
+	if (pmu->aliases_loaded ||
+	    (pmu->cpu_aliases_added && pmu->sysfs_aliases_loaded))
 		return NULL;
 
 	if (pmu_layers_ensure_init())
@@ -1002,17 +2437,21 @@ struct perf_pmu_alias *pmu_layer__find_event(struct perf_pmu *pmu,
 	return alias;
 }
 
-int pmu_layer__load_events(struct perf_pmu *pmu)
+int pmu_layer__load_events_at(struct perf_pmu *pmu, int sysfs_fd)
 {
 	int ret;
 
-	if (!pmu || pmu->aliases_loaded)
+	if (!pmu || pmu->aliases_loaded ||
+	    (pmu->cpu_aliases_added && pmu->sysfs_aliases_loaded))
 		return 0;
 
 	ret = pmu_layers_ensure_init();
 	if (ret)
 		return ret;
 
+	if (sysfs_fd >= 0)
+		active_sysfs_override_fd = sysfs_fd;
+
 	/*
 	 * Any single-event entries cached before full enumeration remain in
 	 * pmu->aliases; top-down iteration fills any missing events cleanly.
@@ -1023,17 +2462,28 @@ int pmu_layer__load_events(struct perf_pmu *pmu)
 		if (!layer->ops->for_each_event)
 			continue;
 		ret = layer->ops->for_each_event(layer, pmu);
-		if (ret) {
-			pmu_layer_finalize_aliases(pmu, /*promote_legacy=*/false);
-			return ret;
-		}
+		if (ret)
+			break;
+	}
+
+	active_sysfs_override_fd = -1;
+	if (ret) {
+		pmu_layer_finalize_aliases(pmu, /*promote_legacy=*/false);
+		return ret;
 	}
 
 	pmu_layer_finalize_aliases(pmu, /*promote_legacy=*/true);
+	if (sysfs_fd >= 0)
+		pmu->eager_sysfs_loaded = true;
 	pmu->aliases_loaded = true;
 	return 0;
 }
 
+int pmu_layer__load_events(struct perf_pmu *pmu)
+{
+	return pmu_layer__load_events_at(pmu, -1);
+}
+
 int pmu_layer__merge_event_table(struct perf_pmu *pmu,
 				 const struct pmu_events_table *table)
 {
@@ -1053,6 +2503,22 @@ int pmu_layer__merge_event_table(struct perf_pmu *pmu,
 	return ret;
 }
 
+int pmu_layer__merge_sys_events(struct perf_pmu *pmu)
+{
+	struct builtin_iter_event_ctx ctx = {
+		.pmu = pmu,
+		.is_common = false,
+		.override_existing = true,
+	};
+	int ret;
+
+	if (!pmu || !pmu->id)
+		return 0;
+
+	ret = pmu_for_each_sys_event(builtin_for_each_sys_event_cb, &ctx);
+	pmu_layer_finalize_aliases(pmu, /*promote_legacy=*/false);
+	return ret;
+}
 
 struct perf_pmu_metric *pmu_layer__find_metric(struct perf_pmu *pmu,
 					       const char *name)
diff --git a/tools/perf/util/pmu-layer.h b/tools/perf/util/pmu-layer.h
index 7d88fceeede4..954436e3fb0f 100644
--- a/tools/perf/util/pmu-layer.h
+++ b/tools/perf/util/pmu-layer.h
@@ -337,6 +337,28 @@ void perf_pmu_free_metricgroup(struct perf_pmu_metricgroup *mg);
 void perf_pmu_metric__to_pmu_metric(const struct perf_pmu_metric *src,
 				    struct pmu_metric *dst);
 
+/**
+ * pmu_layer__encode_filename - Escape '/' as "%2F" for overlay filenames.
+ * @name: Logical event, metric, or metricgroup name.
+ * @buf: Destination buffer for the NUL-terminated encoded filename.
+ * @size: Size of @buf in bytes.
+ *
+ * Return: 0 on success, or -EINVAL / -ENAMETOOLONG on invalid or overly long input.
+ */
+int pmu_layer__encode_filename(const char *name, char *buf, size_t size);
+
+/**
+ * pmu_layer__decode_filename - Decode "%2F" escapes back to '/' in a filename.
+ * @encoded: Encoded filename buffer (need not be NUL-terminated).
+ * @len: Number of bytes to decode from @encoded.
+ * @buf: Destination buffer for the NUL-terminated decoded name.
+ * @size: Size of @buf in bytes.
+ *
+ * Return: 0 on success, or -EINVAL / -ENAMETOOLONG on error.
+ */
+int pmu_layer__decode_filename(const char *encoded, size_t len,
+			       char *buf, size_t size);
+
 /**
  * pmu_layer__find_event - Resolve a single event lazily across all PMU layers.
  * @pmu: Target PMU whose @aliases cache is consulted and updated.
@@ -360,6 +382,16 @@ struct perf_pmu_alias *pmu_layer__find_event(struct perf_pmu *pmu,
  */
 int pmu_layer__load_events(struct perf_pmu *pmu);
 
+/**
+ * pmu_layer__load_events_at - Enumerate all events using a custom sysfs dirfd.
+ * @pmu: Target PMU to populate.
+ * @sysfs_fd: Directory fd representing /sys/bus/event_source/devices/ (used by
+ *            unit tests and eager-load paths), or -1 to use real sysfs.
+ *
+ * Return: 0 on success, or a negative errno on error.
+ */
+int pmu_layer__load_events_at(struct perf_pmu *pmu, int sysfs_fd);
+
 /**
  * pmu_layer__merge_event_table - Merge an explicit events table into @pmu.
  * @pmu: Target PMU whose aliases are created or overridden.
@@ -370,6 +402,14 @@ int pmu_layer__load_events(struct perf_pmu *pmu);
 int pmu_layer__merge_event_table(struct perf_pmu *pmu,
 				 const struct pmu_events_table *table);
 
+/**
+ * pmu_layer__merge_sys_events - Merge matching system PMU table events into @pmu.
+ * @pmu: Target uncore/system PMU with a non-NULL @pmu->id.
+ *
+ * Return: 0 on success, or a negative errno on error.
+ */
+int pmu_layer__merge_sys_events(struct perf_pmu *pmu);
+
 /**
  * pmu_layer__find_metric - Resolve a single metric lazily across all PMU layers.
  * @pmu: Target PMU whose @metrics cache is consulted and updated.
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 6af8cdd17a22..9cb6fcb8b5f2 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -2997,6 +2997,7 @@ void perf_pmu__delete(struct perf_pmu *pmu)
 	zfree(&pmu->name);
 	zfree(&pmu->alias_name);
 	zfree(&pmu->id);
+	zfree(&pmu->cpuid);
 	free(pmu);
 }
 
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 2587279fa0ce..10e5862b7026 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -160,6 +160,8 @@ struct perf_pmu {
 	 * @metrics_table: The metrics table for json metrics in pmu-events.c.
 	 */
 	const struct pmu_metrics_table *metrics_table;
+	/** @cpuid: Cached CPUID string for directory layer lookups. */
+	char *cpuid;
 	/** @sysfs_aliases: Number of sysfs aliases loaded. */
 	uint32_t sysfs_aliases;
 	/** @cpu_json_aliases: Number of json event aliases loaded specific to the CPUID. */
@@ -171,8 +173,12 @@ struct perf_pmu {
 	 * loading all sysfs events.
 	 */
 	uint32_t cpu_common_json_aliases;
+	/** @cpuid_loaded: Has @cpuid been queried? */
+	bool cpuid_loaded;
 	/** @sysfs_aliases_loaded: Are sysfs aliases loaded from disk? */
 	bool sysfs_aliases_loaded;
+	/** @sysfs_events_dir_checked: Has sysfs <pmu>/events/ existence been checked? */
+	bool sysfs_events_dir_checked;
 	/**
 	 * @cpu_aliases_added: Have all json events table entries for the PMU
 	 * been added?
-- 
2.56.1.915.g69d5ec7298-goog

