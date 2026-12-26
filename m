Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251689;
	b=Cwi7pI0udps9BoN54C2XwdCFvRKW43vAw67vl+3DkCgATsYWBvIyC5jhaJcEDjoLPFb/
	 g88CB5zfeWndO33WSs7Zvu+qrpwfCUGeBATYHOVzM7IPzBuoLLeazQG//h0ZwFCgMq2Nc
	 AdtRwgoFlEpawty/hzg7P5u6yGlgqdNi59oEKV1DPEiDqFwpmPXE0KD+UTOasgaFwBK/J
	 PbtcGRaMV81FuFfUlQsEtiT/PaY6Bc/uDSulBJrZa8APJMyjkw4TYi8yFCsWTDTVbGlgM
	 SITdexBKLXMpZd6OqPTIDS6rdHskX9dDMPcbhYOjsVg5Sh5HBYjRGJITDEwLYaYc7Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=x2v9hlipxBSshEacRahQkwzuil6HjZZD2agLAWOECuw=;
	b=i47ibaJ5cw4iNNfTDYS8wa79WW6PFsktYBwvJe8qeBEngrdcl/v0RAA6wpL7Jph59gza
	 c58E9SB+JAN+0qzSSkukt31RyXa1PSGSRYoC2FWvK3upy+3N3VbBw2PHWN8m7rY2dkaA7
	 skktMQWDiLX02G8QL8rybl08ETzmOJTkqByF9SFOMUZgrNT4y/flzLiG7WdTVCm6NYuc7
	 xyc/5RrH4FCHy2M4nSg+dPPGaTkpWr0r9vr3yG48n3s1OBlXahQZLqsW0ZND9/p2HqzsQ
	 /ZHQFAgkY0LXtCf4raWlI3j45+CogGcEh6eCGqV7ywX3qjs572NeJY26P0dE8Otli5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+Hf3uA6;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BE4606A31F
	for <linux-perf-users@vger.kernel.org>; Sat, 26 Dec 2026 02:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23BE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+Hf3uA6
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so1316520a91.2
        for <linux-perf-users@vger.kernel.org>; Fri, 25 Dec 2026 18:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251688; x=1798856488; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2v9hlipxBSshEacRahQkwzuil6HjZZD2agLAWOECuw=;
        b=b+Hf3uA6LNbeGmCj8v88hWrq39QPQXkgBnMJlQFBSByaoIMF1JvDdy/IoVlNAhvUqX
         FQIZIxx1Vta26XTuwimso4Xyi1BmwGGWBPOWHXY+8QMm6geBRX/eV/FMAJfRnWjcDBTn
         K9lrO/lah5a5kMr+oGgGvhqvPFkbpQcbinvc7f8M77lXhu4a1gV4+u7FuuX1vEwvkDUe
         lBcQ+WQVHKA/4c9QEIN71R9qvmxfKi7n7+syBEhyjLOwMdLxPwo0vIqCzb/doPL/9j94
         YFKdCI0nr4gGNsmtlFQgvwk7rJWw4XPlDbDWnEpTUtIXrmtdvyqVjoT5lNliFJMQKy/q
         ToxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251688; x=1798856488;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2v9hlipxBSshEacRahQkwzuil6HjZZD2agLAWOECuw=;
        b=MrHWhb4Sx4RbRbRUE69G/UxEnkXIY4jDdzLWRXOr2Uruiz2m2gCQVjSU+a4WnIRgLJ
         ESTLABCpwNEF1MC9rSUHhSgHVd2VIDhI4e4OxdCkCx0FFMCM4OwwBp0o5EnUPI9mpwVE
         mQtNQdmZOwDv0gq7O1yyvFeuYwj4Yl077Vl4EYGaQ8m0MgDIvt5MK9Zdt9+Uugn1EgCs
         p5XRa+emt/KibJusCsFmLRpRXgLXh9Qs7pmfcDUZO66TQ84VEardLIJI/VLzZAcKAFY1
         L21eNZ2YhON3hRzinhL7LYm7nKD3Ej35aCUuSyg+VWqWsD3T5yGUnQftL3/Il0uaFA7u
         tFQQ==
X-Forwarded-Encrypted: i=1; AL+hErEyRppMpKiLKGSOvtnqX9PREB0XtczwFS8QNdwENjfZs7Y7JYSKiATLPRdnab8vf6hyf0qwCYYljrd00uxpWrau@vger.kernel.org
X-Gm-Message-State: AB4q+uEvSm6lj/rq4QNGA8twikCvull19pk0s61a8AikH59CrXkJDexd
	9GNpRTe2lhveddgd56096ZuUAA6R9nU56uf74pv7ZVcBT7aUC3Sx3ALv
X-Gm-Gg: AZFdTZcy9rVlaFajQBFhu8IsF0WBuscp0HADY7WjQLiaMyD03mCocsdRZ1UhBu7nnzM
	+GG1XE+/jeXm8haeCTEpWarWN8cJW8E/Zx+szleowaIG8KpDSeqJxDR9bU70HJKeDoNajgZh3WX
	rR7dnpGdyE5e1p/m6+FyLh+YMyg8r9wUINMvzhXy0Dhphj8fe6DbuG6NnFJGVG3cWNHZZuwLPPs
	hg/mR/tNANfefYwLgxJ84EML2s1P2NwG55xPjwRQW5kqLtdXy0II7yfwU1EMmJyiIhuIzYgP6GR
	9CWUuPa4DiZ+2FU6rk10mPBtk3wZXDaeofgErL2IcraigYRKozl+CgOWxD7dWn1xjdI4Y7YKxlX
	le8SJcWbTEleMvL8ihszHHSoZ4r9ex7AL2iRdBxcZrUGEJkZrba7uurL5AOdE6ornWJ891uyK49
	t70GaI/Iap0HQAYghd8Bh/lYJqsl3RjDGFcHnpCXbDf9H0vQKz3i6UDucoMDkKm6pyegyjmR4Hk
	1loYxOkKTh1MvlO8IQ7CcVsJFGCXXNBGYjaDR9vw18NlGBRcbq5Lq5OaljjxSLhgoGN551gqr0S
	E3X4XMAf/45HIGfYVH2Cnn4HRNcIJDnX1M3bNVcPNvagQ6ExascNDvGf52O0CNa3MBt9AiWv
X-Received: by 2002:a17:90a:ec8f:b0:3b9:b6cc:7f88 with SMTP id 98e67ed59e1d1-3bbbb6b7824mr11019123a91.53.1798251688354;
        Fri, 25 Dec 2026 18:21:28 -0800 (PST)
Received: from example.org ([103.197.30.140])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm32617496a91.10.2026.12.25.18.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:21:28 -0800 (PST)
Date: Sat, 26 Dec 2026 10:21:21 +0800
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
Subject: [PATCH] perf tools: Stop embedding source path via DOCDIR
Message-ID: <ay8koSS1PXOMEbVH@example.org>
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

DOCDIR embeds the absolute kernel source tree path in every perf binary
since commit 84cfac7f05e1 ("perf tools: Set and pass DOCDIR to
builtin-report.c"). It is only a fallback for uninstalled runs when
perf_tip() fails.

Drop DOCDIR, srcdir, and srcdir_SQ, and derive the fallback path from
perf_exe() at runtime. Installed builds still use TIPDIR.

Signed-off-by: Jeffy Chen <jeffy12354@gmail.com>
---
 tools/perf/Build            |  1 -
 tools/perf/Makefile.config  |  3 ---
 tools/perf/builtin-report.c | 17 ++++++++++++++---
 3 files changed, 14 insertions(+), 7 deletions(-)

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
index 8ca54463a..b5b18a33a 100644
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
@@ -59,6 +59,7 @@
 #include <dlfcn.h>
 #include <errno.h>
 #include <inttypes.h>
+#include <limits.h>
 #include <regex.h>
 #include <linux/ctype.h>
 #include <signal.h>
@@ -669,9 +670,19 @@ static int report__browse_hists(struct report *rep)
 	path = system_path(TIPDIR);
 	if (perf_tip(&help, path) || help == NULL) {
 		/* fallback for people who don't install perf ;-) */
+		char exe[PATH_MAX];
+		char *slash;
+
 		free(path);
-		path = system_path(DOCDIR);
-		if (perf_tip(&help, path) || help == NULL)
+		path = NULL;
+		perf_exe(exe, sizeof(exe) - 1);
+		slash = strrchr(exe, '/');
+		if (slash) {
+			*slash = '\0';
+			if (asprintf(&path, "%s/Documentation", exe) < 0)
+				path = NULL;
+		}
+		if (!path || perf_tip(&help, path) || help == NULL)
 			help = strdup("Cannot load tips.txt file, please install perf!");
 	}
 	free(path);
-- 
2.34.1

