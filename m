Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956189;
	b=DKtma4mSiuJbr0FKsAMVpUKUg8nLJS6CFeMin9ooR5Za7F5PK/NpSzumVx/cTYqKLrAh
	 Te0viAx568D0m86ItMQbdZoB1OSirwm27V9Nhsr9yDAbDWlx3egPF24GzZ/9cAL2tltrV
	 Cgkd4xq6pMKCgvxoXVUbwU5KmCh1If5CfH9cMou5yvFovggCpALG7zBFAfDdKm9uTzYYM
	 ijsfpNtN5h/CLHsT8beYmslI8Z1XgfcAbypLqrNm31NxKtCD8D+u7+gqIo9uZH9hEnftw
	 YrXgIPHSCPOYuET0pKIe3zuzHKybGujF+KSaDEmqPdKE5WUT3BW7OpP5hPhlZjMaQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sSxkvVSIxUmvFSKZfBSLxHJnBz7m82EEr0RtZk6B7zo=;
	b=n7AmxqJ0uWYBP8BRm9JP1BWFt5uFmKwSSm6mlrgM0lE5PuQrksttp+SlBVbSxn3MeRYT
	 K5m8gpxzyBCBg44zkFF6U3SKtQnnviPkAd3+hJJQ9Jm5/pi87b1cul6dqcRh9ThL7xPgK
	 OX8kWi4p9qAd3stFmH1+z9n6RwnlOPjn7TBPwwo2ioOYfOXTYWDNVS1F+HlZ3HGJsJUMt
	 jytE5QKGNTUWofKiJ10GgXkCLbKTfwefh+yYkBWwIlzNPerzwcSZsThvDJx3c7rIPC73e
	 dcAOJrkmnCt11MGvkl6tdlM1dNkoxp6HOqKkbedk51vVbeWSQAw2WiZXYrkEOyCbzPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="DJp8hAy/";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82497606A33E
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 02:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82497606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DJp8hAy/
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so736220eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 18:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796956189; x=1797560989; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSxkvVSIxUmvFSKZfBSLxHJnBz7m82EEr0RtZk6B7zo=;
        b=DJp8hAy/ypbBJK9GnHaj2JoJhYlHVv8CRazKl/Q5O56jaf/Q+KBgALfZtWgN+AbudY
         7kHSmlBgXhUsX0J47kJknFx3E/A+U6ygtxm8dBSLk0KO30Mwspdt3TjynTjfoCmmCj2X
         n+gh8juW3hjpxzAdjmcQxB+lAUFLGwwQOEZOKGn6hFSju1gu3hrgfWLX0u0+gg+Kbl8J
         VWLAEl8dcHvydHBwmuxNKnFOTAzmJhjOdpC9mUB5PuChNTSYB69t8fJWeud7erh3iORr
         UapgWE5W6M3Yr8brxFHWI55jNaat5OS4NqofA+RklMen0J+7twaCXJtPi36OVoqXldll
         KK/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956189; x=1797560989;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSxkvVSIxUmvFSKZfBSLxHJnBz7m82EEr0RtZk6B7zo=;
        b=u0+zxZbgbk2z2dyF+Q+n/vZ9OZhz9VD9kBOm7nac9kdyB3/F4mNExaW5JqEj2Hgnmp
         y47GZaD+6dGyX3c+nWgbr95bzi8UkU+/c1Tbbh3iUEPUjzup/t2DesOSLjOsBfatqcv/
         swNUy3hUy9kOX5Lpf+MlctWex7EJpQEcRBYml7go5Yx/U/NcmEq4TRl/vl3uNikVcXgd
         PTrKup0K3ClJYV/8Fm90hKQMxE9MZrpp5hRVULpiNhWHgCLUdJiNmBacxeq0TNQ+zC+f
         wgaJthQkiYa6Z2+qs4AiEcm/rmqoIAzECpMi0EB3JPIoKuCgmAkLGliGNuSgRQiG1yfQ
         du9Q==
X-Forwarded-Encrypted: i=1; AL+hErE0AlU6Q5XaXObDAgAHscVTxExTW4LS7J6oDjwMi9a26Kr41jGO/l81so4Y7RxJuZcU1ZFlqMEotBoxbhlJd2so@vger.kernel.org
X-Gm-Message-State: AB4q+uFZv84ekGZ7Lphkz5wifVng2cZ1GK658r07hheLTYFal1d/Lli2
	XVGGybcNMVdwu4Y/F1qZ+uNDagv3VrkxA2UnPF2ujEh1kWyANfDF0mQMhDAWc2PhVSwYiphVKlA
	WNBAEpAMQVw==
X-Received: from dydd25.prod.google.com ([2002:a05:693c:61d9:b0:386:9fbb:9f3e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6cab:b0:387:717a:9086
 with SMTP id 5a478bee46e88-389e3641c3bmr1214990eec.21.1796956188214; Thu, 10
 Dec 2026 18:29:48 -0800 (PST)
Date: Thu, 10 Dec 2026 18:29:33 -0800
In-Reply-To: <20261211022943.4144106-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211022943.4144106-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211022943.4144106-2-irogers@google.com>
Subject: [PATCH v4 01/11] perf build: Track dlfilter compiler and linker flags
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
index 74228d1d81ca..1ca525eb1e1f 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -794,14 +794,35 @@ $(OUTPUT)perf-read-vdsox32: perf-read-vdso.c util/find-map.c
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

base-commit: 3dc5484d7309f69647db289939896fe08248ae00
-- 
2.56.1.987.g2ec0ab4260-goog

