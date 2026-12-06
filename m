Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583099;
	b=SRpRow4ipddN+sQJLaExitygzmooGhhUgE/Y3QpGpsQyGW7Wt4cP8xPyV1zRuJrL9dNr
	 rF0x4uZB2up65cuJsEAvbfOZdoxQdNukLAASMa1gOC10J8hFrG7nkMlAslOfRjgWcRFoP
	 JM/lH4gmei8BESrTbJCMJWay+tp4NB6/bVm4hYB6qkjj5SXiTJZYFg/umgVEZ6bqh4+2F
	 k49hGSgkq7yx3CZAW31LFklYZKPi0A10CPgXIJvgk+6QG7w8+c1dUYvID4UmYVbUbU+oY
	 1W19s4SU0MYvhi5Z8sSgL1LPokQ0WFt3eSOuAUMNJNyHE3WepbRViHm+RpoeIJnYDVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pXwDy5dQQjYRXqqrnOeysLZ9KFH/kdG1XADzA2O4Fuw=;
	b=k/7iek0auIOhDM8Ait1sFM0b9sEw2pxLBcxwBxX95zTX7o2wTPUeK0czAU/WoZ3Q2jac
	 LjrcmYEuC8Hy/M9Kt80b7jCvPq8EG/4kT9+uY0gfRFhrBhBX+acWNG2i72mX+JeQIlMnn
	 4vKtoi6GDbOfsPUZ+Y6qOh5Bb3YkzjHA5/K9n0XG9cVa85CIXSJ3JvIdJ1GF7sb1xeDLx
	 ahNzeqB7jRSHNJfWnMPWT4+48UaGwawKecCFL7KNpNdsCFV5oZkEmZCDGslj3BGYPJf1F
	 OQyJkPIJ32Jv6xxJdw5Gfa+Z50+nvbh/YpCRJSD2GGIIJnKGGNsTJTUqD6qjc22QpyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLoweouv;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AD5606A330
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 18:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17AD5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLoweouv
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386df943355so3091274eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 10:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583097; x=1797187897; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXwDy5dQQjYRXqqrnOeysLZ9KFH/kdG1XADzA2O4Fuw=;
        b=cLoweouvRUxMsgUha494iNMc2GviY8Mapxc4F9GozSAGJgzMDwRD/UIuLAoJSkyyKr
         EolAL4BiDs63Blcc81ZGb900KdnS8NtCsJOmVZwOntkA8iL43OLi0+ROVfui8qFOD9si
         top5ZUSGA/IdYcI0ZDJOWVWBmIhcsbrOgjpmlpi2EtKrC/hq/hSIsNR0AN+kPbMAuZKg
         i9N3MilZobmv+wsq1jVym8iITz7DiGaY4L9eJSuI5++RlnqOrymzbClPbilEc8OMYYWv
         QllLnKgkE3NuFQHKMIfBWHSUNj6FLogGa4I7s37lQsTDKCn0jmdUJ5jApnBT/KMldakf
         V1SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583097; x=1797187897;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pXwDy5dQQjYRXqqrnOeysLZ9KFH/kdG1XADzA2O4Fuw=;
        b=rR7SgHLoFyaT/iqSBa5plQnHQ4QaRqbY6VdNA6AcAd3XnnapB01i0h7XH9XwAxjur9
         Jjtylfyy/rD5xpd29qNTspxryMhwa2SnQLacNUbuouvm94AkHablGm5663ZSgXZKdDUc
         ZOBdZLb6hajYLyf7yKXm1Cm/X8REQCY2z81GhqrvV7AKowWak1u/4zKBhKwr82nfnjyl
         ZAo5mZSU8+ghJ1CGsgaVPpZTt1T1/cP8FogY34Lo+U4fmcA7IKkTgRyrLSAQMM7r0qOV
         fl2BcheOhSGMzO4v45IHPJRADDNaafdcoIthmaw3h3v/d/BKV6jOv3WLqUykuMHAQohv
         qxAg==
X-Forwarded-Encrypted: i=1; AL+hErF7jLAqVEsPuoL7kaFjCZAMOJN2XgWO8/8fFFtTuVLrEM9vxygQDwT0tyo5gNkgt4997nlF9d1c25mJZcOXq4q1@vger.kernel.org
X-Gm-Message-State: APuU4Z/pRwPqbfuHPItIByBW97cHr8Or1PD3l+QUaukoyO5MFRvmJSm5
	ELwI1FfybouVHhWbk40jHM/X411zsX9mkwR6g67JqaffcsxthMqwGlPS8Fl1yfLKd529AN5k2i3
	JRezYb4cbOg==
X-Received: from dlfd1-n1.prod.google.com ([2002:a05:701a:c9c1:10b0:1b5:22d1:1ece])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:110:b0:1a9:4d51:8c33
 with SMTP id a92af1059eb24-1b5d710c25cmr11489920c88.18.1796583096782; Sun, 06
 Dec 2026 10:51:36 -0800 (PST)
Date: Sun,  6 Dec 2026 10:51:15 -0800
In-Reply-To: <20261206185123.4143797-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206185123.4143797-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206185123.4143797-2-irogers@google.com>
Subject: [PATCH v2 1/9] perf build: Track dlfilter compiler and linker flags
 instead of FORCE
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit 380b5bd2947a ("perf scripts: Add a coverage harness for perf")
added FORCE to both the $(OUTPUT)dlfilters/%.o and
$(OUTPUT)dlfilters/%.so rules in tools/perf/Makefile.perf so changing
compiler or coverage flags in an existing build directory would rebuild
the dlfilters. Because FORCE makes Make unconditionally run both rules,
all three dlfilter objects and shared libraries are recompiled and
relinked on every incremental no-op build.

Replace FORCE with write-if-changed command tracking files
($(OUTPUT)dlfilters/.dlfilters-cc.cmd and
$(OUTPUT)dlfilters/.dlfilters-ld.cmd), updated atomically only when
CC, EXTRA_CFLAGS, or LDFLAGS change (and already covered by '.*' in
.gitignore and '-name \.*.cmd -delete' in clean). This skips dlfilter
rebuilds on unchanged incremental builds while still recompiling when
CC/EXTRA_CFLAGS change and relinking when LDFLAGS change.

Fixes: 380b5bd2947a ("perf scripts: Add a coverage harness for perf")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Makefile.perf | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 4fc1932b5eeb..a794fe410954 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -788,14 +788,35 @@ $(OUTPUT)perf-read-vdsox32: perf-read-vdso.c util/find-map.c
 	$(QUIET_CC)$(CC) -mx32 $(filter -static,$(LDFLAGS)) -Wall -Werror -o $@ perf-read-vdso.c
 endif
 
-$(OUTPUT)dlfilters/%.o: dlfilters/%.c include/perf/perf_dlfilter.h FORCE
+DLFILTER_CC_CMD = $(CC) -c -Iinclude $(EXTRA_CFLAGS) -fpic
+DLFILTER_LD_CMD = $(CC) $(filter-out -static,$(LDFLAGS)) $(EXTRA_CFLAGS) -shared
+DLFILTER_CC_CMD_SQ = $(subst ','\'',$(DLFILTER_CC_CMD))
+DLFILTER_LD_CMD_SQ = $(subst ','\'',$(DLFILTER_LD_CMD))
+DLFILTER_CC_FLAGS_FILE := $(OUTPUT)dlfilters/.dlfilters-cc.cmd
+DLFILTER_LD_FLAGS_FILE := $(OUTPUT)dlfilters/.dlfilters-ld.cmd
+
+$(DLFILTER_CC_FLAGS_FILE): FORCE
 	$(Q)$(MKDIR) -p $(OUTPUT)dlfilters
-	$(QUIET_CC)$(CC) -c -Iinclude $(EXTRA_CFLAGS) -o $@ -fpic $<
+	$(Q)if [ "$$(cat $@ 2>/dev/null)" != '$(DLFILTER_CC_CMD_SQ)' ]; then \
+		printf '%s' '$(DLFILTER_CC_CMD_SQ)' > $(OUTPUT)dlfilters/.dlfilters-cc.tmp.cmd && \
+		mv -f $(OUTPUT)dlfilters/.dlfilters-cc.tmp.cmd $@; \
+	fi
+
+$(DLFILTER_LD_FLAGS_FILE): FORCE
+	$(Q)$(MKDIR) -p $(OUTPUT)dlfilters
+	$(Q)if [ "$$(cat $@ 2>/dev/null)" != '$(DLFILTER_LD_CMD_SQ)' ]; then \
+		printf '%s' '$(DLFILTER_LD_CMD_SQ)' > $(OUTPUT)dlfilters/.dlfilters-ld.tmp.cmd && \
+		mv -f $(OUTPUT)dlfilters/.dlfilters-ld.tmp.cmd $@; \
+	fi
+
+$(OUTPUT)dlfilters/%.o: dlfilters/%.c include/perf/perf_dlfilter.h $(DLFILTER_CC_FLAGS_FILE)
+	$(Q)$(MKDIR) -p $(OUTPUT)dlfilters
+	$(QUIET_CC)$(DLFILTER_CC_CMD) -o $@ $<
 
 .SECONDARY: $(DLFILTERS:.so=.o)
 
-$(OUTPUT)dlfilters/%.so: $(OUTPUT)dlfilters/%.o FORCE
-	$(QUIET_LINK)$(CC) $(filter-out -static,$(LDFLAGS)) $(EXTRA_CFLAGS) -shared -o $@ $<
+$(OUTPUT)dlfilters/%.so: $(OUTPUT)dlfilters/%.o $(DLFILTER_LD_FLAGS_FILE)
+	$(QUIET_LINK)$(DLFILTER_LD_CMD) -o $@ $<
 
 ifndef NO_JVMTI
 LIBJVMTI_IN := $(OUTPUT)jvmti/jvmti-in.o

base-commit: 114463420e8acafacaecc4f8caf15d544c3801c8
-- 
2.56.1.915.g69d5ec7298-goog

