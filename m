Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830284;
	b=rD7PwshwXbMmhcsBaAatXV0S7/eoeHa2HJ6HcmY/x1ikXhR86Lwh0YGarD9G0GROcuKl
	 FIHb+0XOwTrf309TZAnhA5tu62uQZSIP7V/zIAYglJV/0c9KiCH4w+7FXITffeHhkD5VU
	 6UH/vDeR2ioaR3LSdbyP3fc16lffESNZdHpogy/HSTY96HmAWxhCYwzSexfhiQstwwm5X
	 BZ+iHGHzPdJOzD+nl7AcWX5OhUYZEulQTiUA0ZTncaU0qR8a6iPsdFX/gVQTX4FdtWdaE
	 T3CSgAwzsSkqatKrbVaVOROPaxZLWqQZS/0eLMJU+UencLG2PBVQNCr4V2JRcxgjIdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MXViZ9RlCya8Dw6Ga0Uxxy5aeDI9NuU9Pt9P8aPzd0M=;
	b=aZ9JjPIK4d2ampWbM6g+8P9cuNB0aysCC9q1seOR0wQSU/ffs7TXWsZ0CrTgkm0zLhlJ
	 1E0a+MDkCy4bOhnDSd98Ew/K7TwRXI4MyDME66f82EaJ4H9L8Vku6BVMlmGkbo1WulbfT
	 KpFkab1zQIaDNzvGM62Cz/k+asiHeuY926B5/Wo+tVrA3nsJwSvQ6+ZMWLLn/zOTj4NWS
	 ptnAB+2NnQSFTyAq8U9M/9thBnT8Fibz9uwnm5F9Z1VamGIAJTvw2KV2ds08hEaaxrrPq
	 uFySRgfTY7RBwpS/lquvxXkDMYYHOXbB6v+c0V+DtZRunfDZilwm0XoD8XW7fBQAZLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YK7Vi5qv;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D760C606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 05:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D760C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YK7Vi5qv
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd69954c755so2940763a12.3
        for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 21:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830283; x=1798435083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXViZ9RlCya8Dw6Ga0Uxxy5aeDI9NuU9Pt9P8aPzd0M=;
        b=YK7Vi5qvR/S8gag2SKHrUtbs1UzAx0GkTQtIRbk/AiqlzusaWXyVXhyEA+T0Q7QaMA
         ydx8iySfWnd4d17OXBC8tbvLpA4hVHHYQPHV2ALq9M4k/XsKLgzj2Sku334GL4a14Iis
         o7avfNcsnM0qoc/skuVEKapztemXSjqcS8MJv1yt7JqzAX6UIcy/sXCdxkziDl3jSq2R
         cDJ+4ctnbXJBE9eiMt13N1WaqxJ38ZjvBiVBipYECGZHU/zrNIL0i2jjCsxzGvGNeRXo
         BTL4Hw6KFr+1BC1Re0++Sh/NqOM0EejE1+hEoQQghmIfZFU1fu3TYxMaCtyB1/GARn31
         TDQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830283; x=1798435083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MXViZ9RlCya8Dw6Ga0Uxxy5aeDI9NuU9Pt9P8aPzd0M=;
        b=0wsOSFMFbPMtjbEGB9bfnTjba6oBC53UFHLQ7f882bf1hppnJm2i9ZObA486ew7ZIX
         UXAjry2U0vXdcVdk5Bxh59pUY0thVCYDbAzlj9DfWEkr+CKeQ6FWgo4Xqlqm35phXvAR
         EttTDojfmMs3PO4y/U6rXzpA7nl+SgcWkUEqeZRS7z/rlciYMJAy4DDhkBht7gd0FyoB
         qh0Cay4ZbmrucVOcK6S6qj+ty842jG+w24hX1HO0VfnxqcSc7Ji0UYjlWjRWI1EN4W8i
         bQh3YfuM85xh09dlNNuJ/scY0qJXroY6XRJ5NI61X32Ezz3z/sgw8bemX3KdHnSXEteg
         0Krg==
X-Gm-Message-State: AB4q+uE9KrNr3P5XKi/c6W8+/hDwWkAFb+cECObdW/oywXiiLrSA42Ts
	WcMaVUGLgQIhsDA8nhDjdXyaCvAC7nzyXecB9eikZUb7ra4CgSgL3n2LabRj4Q==
X-Gm-Gg: AZFdTZey5qf5YkaEFVfy3giOi3O90FZ5qO51FJuASmc+NSTAIFzIEO606y/1q3Ai3yg
	wV4sa3K/AtKbGxeAvAd1RF/IBMWQieavmBtUWVyrQYIkiSprymRV9sgpW2osIQ7lvrZL5DR+iiW
	sRM/MUnd5p4WIk3e5AYbdzbpAQ1Kh00ndMGrL7+YYdl2HqiOXY0QKtMxf2ySx4O0SDqU0xzwn+j
	4lUhBbYNPcAkXUKexP7Vlt4lZSo77KouIknRC+/S86kUtUYkYa6em8E1QRnTuWA0ZVWgWDUwIbj
	bL5MegM80cmhRdB8nmwFZOyZNZK/8zmrQ1375OH2AQqYMuj9YwFGJBoQ0e/MZY3YahVJu9GFtSS
	JyQFdgD7oHgmDF46rgj4TzoE67DSQ9tO6mizBe80FKy2YD2AZ+dRmjHgYj/gadR/rqhhFRwpcix
	hiVWtdX7KGcXi88rxv8EvoIbm2GGkwf7bfhI+Tu/40CM1tIkA1WfHweqvVd2BBOgMS93KEEZ3aw
	jNQtZfYk8XcsKk3PSErFCTDCGUZjJYtpjyCRk+XTBINPhCWDo+0Do9NdQZz/+RDoeR/1JaEv+Gp
	wvsW4VEtAi4I51YYMXMsyzscUfI31f5XefEIPV3JBVKPq1L2B6K+ns71QNScoh7MuTe15jn67P6
	DH046bFRtcsBBdZ00x6BDOcn6u1hCBaNSbwtwbw==
X-Received: by 2002:a17:90b:264b:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b9b68f9686mr3830949a91.28.1797830283038;
        Sun, 20 Dec 2026 21:18:03 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm8282136a91.2.2026.12.20.21.18.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 21:18:02 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: namhyung@kernel.org,
	acme@kernel.org,
	irogers@google.com,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: [PATCH v4] perf stat: Escape cgroup names in JSON output
Date: Mon, 21 Dec 2026 13:17:56 +0800
Message-ID: <20261221051756.8062-1-luckilystar08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218013445.94382-1-luckilystar08@gmail.com>
References: <20261218013445.94382-1-luckilystar08@gmail.com>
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

From: Ng Tian Xun <tianxun.ng@bytedance.com>

The cgroup field in perf stat JSON output prints the name with %s.
A systemd-style name with a literal backslash-x escape produces
invalid JSON. A literal backslash-n is valid JSON but decodes to a
different name.

Share the existing JSON string writer from perf data convert with perf
stat. Treat input as unsigned bytes to escape ASCII control characters
without changing UTF-8. Write unescaped runs with fwrite() to avoid one
write per byte on an unbuffered stream such as stderr.

Test the cgroup field formatter directly using a memory stream. Check
the field separator and exact output for empty and ordinary names,
literal backslashes, quotes, control bytes, and UTF-8. This needs no
cgroup mount, workload, or permission to open perf events.

On x86-64 and arm64, the unit test fails with the unescaped formatter
and passes with the fix. The existing stat JSON and data conversion
tests also pass.

Fixes: df936cadfb58 ("perf stat: Add JSON output option")
Link: https://lore.kernel.org/r/ayZJoOBEPuAhcMhN@google.com
Signed-off-by: Ng Tian Xun <tianxun.ng@bytedance.com>
---
Changes in v4:
- Replace the cgroup shell test with a direct formatter unit test, as
  suggested in v3 review. No subprocess decoding or shellcheck
  annotation remains.
- Keep the batched JSON string encoder from v3.
- Verify the unescaped control fails and the fixed unit test passes on
  x86-64 and arm64. On both, seven supported cgroup names round-trip with
  positive CPU-clock counts, all 13 stat JSON checks pass, and perf data
  conversion passes in both file and pipe modes.

v3: https://lore.kernel.org/r/20261218013445.94382-1-luckilystar08@gmail.com

 tools/perf/tests/builtin-test.c     |  1 +
 tools/perf/tests/stat.c             | 44 +++++++++++++++++++++++++++
 tools/perf/tests/tests.h            |  1 +
 tools/perf/util/data-convert-json.c | 43 ++++-----------------------
 tools/perf/util/stat-display.c      |  7 +++--
 tools/perf/util/stat.h              |  1 +
 tools/perf/util/string.c            | 46 +++++++++++++++++++++++++++++
 tools/perf/util/string2.h           |  3 ++
 8 files changed, 105 insertions(+), 41 deletions(-)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index 0b8897fd42cace9381981c1e2cf5402be0026c90..f9758a0082063c4b55144c9321c95f4267a55817 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -148,6 +148,7 @@ static struct test_suite *generic_tests[] = {
 	&suite__synthesize_stat_config,
 	&suite__synthesize_stat,
 	&suite__synthesize_stat_round,
+	&suite__stat_cgroup_json,
 	&suite__event_update,
 	&suite__event_times,
 	&suite__backward_ring_buffer,
diff --git a/tools/perf/tests/stat.c b/tools/perf/tests/stat.c
index d60983657bade253fd3a233d20431a15acdfd973..3b47db475a67e36150555c051fd90214a3d89836 100644
--- a/tools/perf/tests/stat.c
+++ b/tools/perf/tests/stat.c
@@ -1,5 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/compiler.h>
+#include <linux/kernel.h>
+#include <stdlib.h>
+#include <string.h>
 #include "event.h"
 #include "tests.h"
 #include "stat.h"
@@ -116,6 +119,47 @@ static int test__synthesize_stat_round(struct test_suite *test __maybe_unused, i
 	return 0;
 }
 
+static int test__stat_cgroup_json(struct test_suite *test __maybe_unused,
+				 int subtest __maybe_unused)
+{
+	static const struct {
+		const char *sep;
+		const char *name;
+		const char *expected;
+	} cases[] = {
+		{ "", "", "\"cgroup\" : \"\"" },
+		{ ", ", "system.slice/test.service",
+		  ", \"cgroup\" : \"system.slice/test.service\"" },
+		{ ", ", "test\\x2ddata", ", \"cgroup\" : \"test\\\\x2ddata\"" },
+		{ ", ", "literal\\n", ", \"cgroup\" : \"literal\\\\n\"" },
+		{ ", ", "\"\b\f\n\r\t\001\037",
+		  ", \"cgroup\" : \"\\\"\\b\\f\\n\\r\\t\\u0001\\u001f\"" },
+		{ ", ", "caf\xc3\xa9", ", \"cgroup\" : \"caf\xc3\xa9\"" },
+	};
+
+	for (size_t idx = 0; idx < ARRAY_SIZE(cases); idx++) {
+		const char *expected = cases[idx].expected;
+		char *actual = NULL;
+		size_t size;
+		FILE *output = open_memstream(&actual, &size);
+		bool match;
+		int ret;
+
+		TEST_ASSERT_VAL("failed to open JSON stream", output);
+		perf_stat__print_cgroup_json(output, cases[idx].sep, cases[idx].name);
+		ret = fclose(output);
+		match = !ret && size == strlen(expected) && !memcmp(actual, expected, size);
+		if (!ret && !match)
+			pr_debug("expected %s, got %s\n", expected, actual);
+		free(actual);
+		TEST_ASSERT_VAL("failed to close JSON stream", !ret);
+		TEST_ASSERT_VAL("unexpected cgroup JSON", match);
+	}
+
+	return TEST_OK;
+}
+
 DEFINE_SUITE("Synthesize stat config", synthesize_stat_config);
 DEFINE_SUITE("Synthesize stat", synthesize_stat);
 DEFINE_SUITE("Synthesize stat round", synthesize_stat_round);
+DEFINE_SUITE("perf stat JSON cgroup name escaping", stat_cgroup_json);
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index 20ae3609892b612e92bc0881e301d4f295b764ec..8f95a973a1f6a9a916c54d7d17e49b43fe5ec763 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -171,6 +171,7 @@ DECLARE_SUITE(cpu_map);
 DECLARE_SUITE(synthesize_stat_config);
 DECLARE_SUITE(synthesize_stat);
 DECLARE_SUITE(synthesize_stat_round);
+DECLARE_SUITE(stat_cgroup_json);
 DECLARE_SUITE(event_update);
 DECLARE_SUITE(event_times);
 DECLARE_SUITE(backward_ring_buffer);
diff --git a/tools/perf/util/data-convert-json.c b/tools/perf/util/data-convert-json.c
index 40888b7c446710698d1479021e14daca2dcae54b..d7a2640268dd1436862267df44ea19a97c892e68 100644
--- a/tools/perf/util/data-convert-json.c
+++ b/tools/perf/util/data-convert-json.c
@@ -24,6 +24,7 @@
 #include "util/header.h"
 #include "util/map.h"
 #include "util/session.h"
+#include "util/string2.h"
 #include "util/symbol.h"
 #include "util/thread.h"
 #include "util/time-utils.h"
@@ -45,40 +46,6 @@ struct convert_json {
 	u64 skipped;
 };
 
-// Outputs a JSON-encoded string surrounded by quotes with characters escaped.
-static void output_json_string(FILE *out, const char *s)
-{
-	fputc('"', out);
-	if (!s)
-		goto out;
-
-	while (*s) {
-		switch (*s) {
-
-		// required escapes with special forms as per RFC 8259
-		case '"':  fputs("\\\"", out); break;
-		case '\\': fputs("\\\\", out); break;
-		case '\b': fputs("\\b", out);  break;
-		case '\f': fputs("\\f", out);  break;
-		case '\n': fputs("\\n", out);  break;
-		case '\r': fputs("\\r", out);  break;
-		case '\t': fputs("\\t", out);  break;
-
-		default:
-			// all other control characters must be escaped by hex code
-			if (*s <= 0x1f)
-				fprintf(out, "\\u%04x", *s);
-			else
-				fputc(*s, out);
-			break;
-		}
-
-		++s;
-	}
-out:
-	fputc('"', out);
-}
-
 // Outputs an optional comma, newline and indentation to delimit a new value
 // from the previous one in a JSON object or array.
 static void output_json_delimiters(FILE *out, bool comma, int depth)
@@ -109,9 +76,9 @@ static void output_json_key_string(FILE *out, bool comma, int depth,
 		const char *key, const char *value)
 {
 	output_json_delimiters(out, comma, depth);
-	output_json_string(out, key);
+	fprint_json_string(out, key);
 	fputs(": ", out);
-	output_json_string(out, value);
+	fprint_json_string(out, value);
 }
 
 // Outputs a JSON key-value pair where the value is a printf format string.
@@ -122,7 +89,7 @@ static void output_json_key_format(FILE *out, bool comma, int depth,
 	va_list args;
 
 	output_json_delimiters(out, comma, depth);
-	output_json_string(out, key);
+	fprint_json_string(out, key);
 	fputs(": ", out);
 	va_start(args, format);
 	vfprintf(out,  format, args);
@@ -324,7 +291,7 @@ static void output_headers(struct perf_session *session, struct convert_json *c)
 	output_json_key_format(out, true, 2, "cmdline", "[");
 	for (i = 0; i < env->nr_cmdline; i++) {
 		output_json_delimiters(out, i != 0, 3);
-		output_json_string(c->out, env->cmdline_argv[i]);
+		fprint_json_string(c->out, env->cmdline_argv[i]);
 	}
 	output_json_format(out, false, 2, "]");
 }
diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-display.c
index b337cc23f413185147a3ca62a1027e5fd523c254..c58fad041a11a0c5866561fa11076d6d600c9162 100644
--- a/tools/perf/util/stat-display.c
+++ b/tools/perf/util/stat-display.c
@@ -234,9 +234,10 @@ static void print_cgroup_csv(struct perf_stat_config *config, const char *cgrp_n
 	fprintf(config->output, "%s%s", config->csv_sep, cgrp_name);
 }
 
-static void print_cgroup_json(struct outstate *os, const char *cgrp_name)
+void perf_stat__print_cgroup_json(FILE *output, const char *sep, const char *cgrp_name)
 {
-	json_out(os, "\"cgroup\" : \"%s\"", cgrp_name);
+	fprintf(output, "%s\"cgroup\" : ", sep);
+	fprint_json_string(output, cgrp_name);
 }
 
 static void print_cgroup(struct perf_stat_config *config, struct outstate *os,
@@ -246,7 +247,7 @@ static void print_cgroup(struct perf_stat_config *config, struct outstate *os,
 		const char *cgrp_name = cgrp ? cgrp->name  : "";
 
 		if (config->json_output)
-			print_cgroup_json(os, cgrp_name);
+			perf_stat__print_cgroup_json(os->fh, json_sep(os), cgrp_name);
 		else if (config->csv_output)
 			print_cgroup_csv(config, cgrp_name);
 		else
diff --git a/tools/perf/util/stat.h b/tools/perf/util/stat.h
index e3598037a6aa8046386a762344a9bb456c0ad623..aa7f5d4a60b7c8acf9bd9bb7dc81103f7cf12d85 100644
--- a/tools/perf/util/stat.h
+++ b/tools/perf/util/stat.h
@@ -202,6 +202,7 @@ size_t perf_event__fprintf_stat(union perf_event *event, FILE *fp);
 size_t perf_event__fprintf_stat_round(union perf_event *event, FILE *fp);
 size_t perf_event__fprintf_stat_config(union perf_event *event, FILE *fp);
 
+void perf_stat__print_cgroup_json(FILE *output, const char *sep, const char *cgrp_name);
 void evlist__print_counters(struct evlist *evlist, struct perf_stat_config *config,
 			    struct target *_target, struct timespec *ts, int argc, const char **argv);
 
diff --git a/tools/perf/util/string.c b/tools/perf/util/string.c
index c0e927bbadf6ff8e3a75757b375afd089a87da43..9eeee43c200f5d89bbea54eae3e2a1dab2a3257d 100644
--- a/tools/perf/util/string.c
+++ b/tools/perf/util/string.c
@@ -458,3 +458,49 @@ char *strreplace_chars(char needle, const char *haystack, const char *replace)
 
 	return new_s;
 }
+
+// Outputs a JSON-encoded string surrounded by quotes with characters escaped.
+void fprint_json_string(FILE *out, const char *str)
+{
+	const unsigned char *s = (const unsigned char *)(str ?: "");
+	const unsigned char *start = s;
+
+	fputc('"', out);
+	for (; *s; s++) {
+		if (*s >= 0x20 && *s != '"' && *s != '\\')
+			continue;
+		if (s != start)
+			fwrite(start, 1, s - start, out);
+
+		switch (*s) {
+		case '"':
+			fputs("\\\"", out);
+			break;
+		case '\\':
+			fputs("\\\\", out);
+			break;
+		case '\b':
+			fputs("\\b", out);
+			break;
+		case '\f':
+			fputs("\\f", out);
+			break;
+		case '\n':
+			fputs("\\n", out);
+			break;
+		case '\r':
+			fputs("\\r", out);
+			break;
+		case '\t':
+			fputs("\\t", out);
+			break;
+		default:
+			fprintf(out, "\\u%04x", (unsigned int)*s);
+			break;
+		}
+		start = s + 1;
+	}
+	if (s != start)
+		fwrite(start, 1, s - start, out);
+	fputc('"', out);
+}
diff --git a/tools/perf/util/string2.h b/tools/perf/util/string2.h
index 4c8bff47cfd3014d92d3082f642fbf1c14b2ec3d..f04d3e59320ea47dabf1c8ba4bb9030018499a24 100644
--- a/tools/perf/util/string2.h
+++ b/tools/perf/util/string2.h
@@ -6,6 +6,7 @@
 #include <linux/types.h>
 #include <sys/types.h> // pid_t
 #include <stddef.h>
+#include <stdio.h>
 #include <string.h>
 
 extern const char *graph_dotted_line;
@@ -43,4 +44,6 @@ char *strdup_esq(const char *str);
 unsigned int hex(char c);
 char *strreplace_chars(char needle, const char *haystack, const char *replace);
 
+void fprint_json_string(FILE *out, const char *s);
+
 #endif /* PERF_STRING_H */
