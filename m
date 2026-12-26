Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260121;
	b=RrGknvtZEG/6QSfa0ognU2QLcxqvJ3DiSkOFvjO8oQx4OJe9rvziw7W+DeJKtmHcBbeJ
	 WyM0FR6s5ksFSSK+VPTDh+fBtgJK2XEh7fdy8JakkXUhQ0IUS1i5Vn2WeWDsXt/zMR/YL
	 1KzTVcyarJoIakQNpV0LLRw50nNUxeY2ij+OaoWHE6sTc5E2NAFRS28BxdrqEp/lTfJ1F
	 aisMdUWq78nr6wh+op9hc/nnWm3Y4mfRTPgondS5rpBFkvgTYEMBYYdt6AUdgqVIAyITN
	 NBINtY0ACP7+YFfyPeg6I4H5sWmX8pM2QdRllv8XM/qfXKhiSoHOJFGAdlg9eiPU/bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:References;
	bh=zIJ651g9k1W5lqIaVHSWpow0lhcUoMAUKj9wJjI82gE=;
	b=jgpNKZWc1ccImmweJMwROIAEsae0eBKRSNE8i1aUxpQvqTTVBEAXvBwchseH0BcN+X6V
	 jK3GLAmGAL1vzdqK2U9iRd301v0SqaMGjUXupy2JTlmH6Nzwq5ya2TC0hAmMf/B8OlkKa
	 YE1xjUhlOUurBfczvLkUv9nveQnxUeEW6nzRJ+0tYJlRtseqpgDQOUyJMy1FtHFoVhCx5
	 TX4YgO4mi7vCImXgqIj6BmT8qIln9fYKLrPvRyRgg6rw0CwMECC7H1FeDcEeGiw//xPbQ
	 4wzGagGPgmdI/yLHxqq5C7goR5aj31WT3lyc2vup1eRScdQOnUYcXzHp/xr54C6i/hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNHN48Op;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819CD606A31A
	for <linux-perf-users@vger.kernel.org>; Sat, 26 Dec 2026 04:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNHN48Op
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7726a6457so18836135ad.2
        for <linux-perf-users@vger.kernel.org>; Fri, 25 Dec 2026 20:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260121; x=1798864921; darn=vger.kernel.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zIJ651g9k1W5lqIaVHSWpow0lhcUoMAUKj9wJjI82gE=;
        b=mNHN48Opekw/Kk7DPgdDXDz3k+otIMPXL9FLeD+P5sx4YSxo/RQ6wGJRCfJWX0/LNt
         LJa65l/GfpRcYcQyG2LUNEabdYITOT62fRr6vfgFSVhK35fa4VEm6z9rmItBYJUI4XJ2
         hz0/iolTqdlN56MOQQ1XPYGrYbUA4m2B47WevinAcWmWbIxEJE99zWIKB65DaDSkLDAV
         i1SpwfqBEkx9JzVrvfoG9zI5BXxNJAOGmPqIScUTuRsDI1XJ8u0awJNDrrmh8LwqUL8O
         YaO5xmP1sDl8fudEWhqiry6JR16d1+sx3e/CUT0QzO6At31WNexY6dEfWdLGM/m8I/5K
         wBBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260121; x=1798864921;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zIJ651g9k1W5lqIaVHSWpow0lhcUoMAUKj9wJjI82gE=;
        b=sLsLNP6lfLpVntq7mRh7CbjKX/NIutEN7DylWCDy2Wsb8wmqseiDYtpZx0Apx+GzNr
         O7vCJRfSd2x4gMLXkn7TAC69B1KyJIObabc5M7JWqxqlhf8S1/MUmKqK7j903YS5TGgG
         X29XpbtIkbdVhAfwnSDj7l/dPX3HxabSojtggeWumuljtZh6G5VCrsV2ZulkmDWz3u3a
         3m0gbKa+0dyik4JKDKGA6voXOg3Ksx73A/JUVA5pE1lj0HC69AUZciCdexU7IvP9590T
         ugFQNn73h1tlLhM0Kh0cJVsb0KwGSmNztBjJKQ+5ojax3KZmRXGl9giAX9sKyWcGzSgJ
         rZHA==
X-Forwarded-Encrypted: i=1; AL+hErG3WQr5keKWKrPkl3DyAfVAyaquuAHBf3rdxbL3ME77BG6am4bkLLlDWb+jV/0PVyVuZuZ0usV89OfnXCzcsrHG@vger.kernel.org
X-Gm-Message-State: AB4q+uHrJbSNzDOWtDjR1WTRat/bzJHXyeZWyHyBVDgLElsYylnLHo9k
	ExlmXV0GhqlaentHdYwAmv0EhmuQTxuD+/Uehc6te+WSx9/1jXZwJ0Hg
X-Gm-Gg: AZFdTZevJ+8GJkoQMEu3v+/DWKJ8SLhhI3YjGh8fwPfqHsNj5S+i8g1g/gm8bkRzsDS
	lhF5g5QSMtjD1HFH8wR9X8NiSyfvdf+Z/28oMaFRZQL0rkCfzKEmHIsCGBBtQ0px+OaUM7KM0CX
	qX/re+j6AxAqKtuda3QC52uyJ3ZEH80eqgY0xh3pQBOxMrdb3OwhZ/MsR/aF78eiP+hD9gf9N/v
	zVJPShTjUOLbrylxlDsOczmSYxfF8t3eGcpP8ObH9Q7/nTsxVBtW99D4rBYRCSm5g1PiJN1+Grn
	XemSFwvj3Hb0lGvM/kBsFL2rO+QUvjwLN5HIaD4JZ5WXP1jgQ/mMfTfPtpzXgUif8gnAEEX9I6t
	XCLe4HFBQxDe7jWx3qzcqr3aRIDdKXedGHcnDQDp4ZBbNIFx+WeY+T+k9BbuuK95jIgpdiEIgLa
	8Wvg8fWq0BbQNDUp7XJSXkebOxI0jKdRyqXR9BcsHujj59970cTw8q2ltK4jQjrNJfyiilktlKM
	+KVNz5IGqAa9UFoWWXIF3D7SutlKgBnZ7IMsWdeznWFfmcVUIAKcbqdRCwps1daLcYPm3XUb7ND
	qh7n/Dn2Zi/rXSdj429Sqh2V8qc4KCy0DVwk4Ty9kiKysiDUX20=
X-Received: by 2002:a17:903:244f:b0:2f4:2a5:ddb2 with SMTP id d9443c01a7336-2f772334c7dmr112497025ad.60.1798260120685;
        Fri, 25 Dec 2026 20:42:00 -0800 (PST)
Received: from example.org ([103.197.30.140])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm140848225ad.25.2026.12.25.20.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:41:59 -0800 (PST)
Date: Sat, 26 Dec 2026 12:41:53 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: [PATCH v2] perf tools: Stop embedding source path via DOCDIR
Message-ID: <ay9FkYF8CcwF5J_6@example.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ay8koSS1PXOMEbVH@example.org>
References: <ay8koSS1PXOMEbVH@example.org>

DOCDIR embeds the absolute kernel source path since commit 84cfac7f05e1
("perf tools: Set and pass DOCDIR to builtin-report.c"), used only as an
uninstalled fallback when perf_tip() fails.

Drop DOCDIR, srcdir, and srcdir_SQ. At runtime, use perf_exe() to check
<exe_dir>/Documentation then <exe_dir>/source/Documentation (via the
$(OUTPUT)/source symlink for O= builds, following tests-scripts.c).
Installed builds still use TIPDIR.

Signed-off-by: Jeffy Chen <jeffy12354@gmail.com>
---

Changes in v2:
- Also probe <exe_dir>/source/Documentation after
  <exe_dir>/Documentation so uninstalled O= builds find tips.txt via
  the $(OUTPUT)/source symlink created by Makefile.perf (following
  tests/tests-scripts.c).
- Pass sizeof(exe) rather than sizeof(exe) - 1 to perf_exe(), since
  perf_exe() already reserves one byte for the NUL terminator in
  readlink().
- Explicitly include <stdio.h> and <string.h> for asprintf() and
  strrchr(), and use !help instead of help == NULL.

 tools/perf/Build            |  1 -
 tools/perf/Makefile.config  |  3 ---
 tools/perf/builtin-report.c | 36 +++++++++++++++++++++++++++++++-----
 3 files changed, 31 insertions(+), 9 deletions(-)

diff --git a/tools/perf/Build b/tools/perf/Build
index dcba5ba55..035f1b61a 100644
--- a/tools/perf/Build
+++ b/tools/perf/Build
@@ -54,7 +54,6 @@ CFLAGS_perf.o              += -DPERF_HTML_PATH="BUILD_STR($(htmldir_SQ))"	\
 			      -DPREFIX="BUILD_STR($(prefix_SQ))"
 CFLAGS_builtin-trace.o	   += -DSTRACE_GROUPS_DIR="BUILD_STR($(STRACE_GROUPS_DIR_SQ))"
 CFLAGS_builtin-report.o	   += -DTIPDIR="BUILD_STR($(tipdir_SQ))"
-CFLAGS_builtin-report.o	   += -DDOCDIR="BUILD_STR($(srcdir_SQ)/Documentation)"
 
 perf-util-y += util/
 perf-util-y += arch/
diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 576afb8eb..2ddd863cd 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -1261,7 +1261,6 @@ template_dir = share/perf-core/templates
 STRACE_GROUPS_DIR = share/perf-core/strace/groups
 htmldir = share/doc/perf-doc
 tipdir = share/doc/perf-tip
-srcdir = $(srctree)/tools/perf
 ifeq ($(prefix),/usr)
 sysconfdir = /etc
 ETC_PERFCONFIG = $(sysconfdir)/perfconfig
@@ -1295,7 +1294,6 @@ tipdir_SQ = $(subst ','\'',$(tipdir))
 prefix_SQ = $(subst ','\'',$(prefix))
 sysconfdir_SQ = $(subst ','\'',$(sysconfdir))
 libdir_SQ = $(subst ','\'',$(libdir))
-srcdir_SQ = $(subst ','\'',$(srcdir))
 
 ifneq ($(filter /%,$(firstword $(perfexecdir))),)
 perfexec_instdir = $(perfexecdir)
@@ -1362,7 +1360,6 @@ $(call detected_var,perfexecdir_SQ)
 $(call detected_var,libbpf_include_dir_SQ)
 $(call detected_var,perf_examples_dir_SQ)
 $(call detected_var,tipdir_SQ)
-$(call detected_var,srcdir_SQ)
 $(call detected_var,LIBDIR)
 $(call detected_var,GTK_CFLAGS)
 $(call detected_var,PYTHON_EMBED_CCOPTS)
diff --git a/tools/perf/builtin-report.c b/tools/perf/builtin-report.c
index 8ca54463a..6a4097cc2 100644
--- a/tools/perf/builtin-report.c
+++ b/tools/perf/builtin-report.c
@@ -50,7 +50,7 @@
 #include "util/auxtrace.h"
 #include "util/units.h"
 #include "util/unwind.h"
-#include "util/util.h" // perf_tip()
+#include "util/util.h" /* perf_exe(), perf_tip() */
 #include "ui/keysyms.h"
 #include "ui/ui.h"
 #include "ui/progress.h"
@@ -59,9 +59,12 @@
 #include <dlfcn.h>
 #include <errno.h>
 #include <inttypes.h>
+#include <limits.h>
 #include <regex.h>
 #include <linux/ctype.h>
 #include <signal.h>
+#include <stdio.h>
+#include <string.h>
 #include <linux/bitmap.h>
 #include <linux/list_sort.h>
 #include <linux/string.h>
@@ -667,11 +670,34 @@ static int report__browse_hists(struct report *rep)
 	char *help = NULL, *path = NULL;
 
 	path = system_path(TIPDIR);
-	if (perf_tip(&help, path) || help == NULL) {
+	if (perf_tip(&help, path) || !help) {
 		/* fallback for people who don't install perf ;-) */
-		free(path);
-		path = system_path(DOCDIR);
-		if (perf_tip(&help, path) || help == NULL)
+		static const char *const doc_dirs[] = {
+			"Documentation",
+			"source/Documentation",
+		};
+		char exe[PATH_MAX];
+		char *slash;
+		bool found = false;
+
+		perf_exe(exe, sizeof(exe));
+		slash = strrchr(exe, '/');
+		if (slash) {
+			*slash = '\0';
+			for (size_t i = 0; i < ARRAY_SIZE(doc_dirs); i++) {
+				free(path);
+				if (asprintf(&path, "%s/%s", exe,
+					     doc_dirs[i]) < 0) {
+					path = NULL;
+					break;
+				}
+				if (!perf_tip(&help, path) && help) {
+					found = true;
+					break;
+				}
+			}
+		}
+		if (!found)
 			help = strdup("Cannot load tips.txt file, please install perf!");
 	}
 	free(path);
-- 
2.34.1

