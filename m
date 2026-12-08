Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763079;
	b=zW47Sw8mhHaJl1SfRyy7SBkGtULO0OPb9YmTnOuOhdTm1ichHJs5IsZgQZI6dGOxNv3x
	 ORK+xDZsoxGtKcv9/U/iQKWJcQKf3Quh+fDcuFg9rACfiHH9flXUqhYpjwPtWETZ7Bp90
	 4q3ZwiuC0776Cb/ZW5m4I/k/YwFCd7AdvispqbnqoCnpKZNMHTGzuDda2sjzhcq3LrubJ
	 Cniv9gqhr6CZIVJsMaoLLUFwtYVWflxK1eR/0mGwmZpn2u/AZpHf4X15j8b3GuVnn4nLA
	 psYRmFr4jBw++zmxwvhOCSO93UPeWl9PWsrUzgeBmzCVEqDiJe8ibVHUSMxsfxymDLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iS8EY9eId6SEKSpDWyOLV2oGEyFcW/3irY5eGr8umoA=;
	b=VfdSoem7cEVZ91L9FKJkql3zO6gWwVzjlSrwzN7Xfzo5Fm4dO4EzhJDx40DMP1hEecBO
	 KeoXk3Wu1Bo2sB4EK+8U9LbWW9q4fkO3VIioMv5sDj+TuCrEYKkhKD5orsyRqJgKlH5Hr
	 qgepakyr0E6w8D7MgFKwF308u2S9Oub+TGP4kxsbTE/IbkXzJnN3ZqkaX6deAipvIWrIN
	 kGdf1Sl1g3gL41ltBk3HcVCvT6+heHbO8v6GeJOkXX+q61HOal/7BzJqKrEc8Tj8ZfLl4
	 iP+D8vRifLtu/U+DeO3vmBGna4dc2rh2j9tlYWgSkKvDi61zdNXRT23XI6PD6F2nfjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WebbK8tQ;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51520606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51520606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WebbK8tQ
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so355073eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:51:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796763078; x=1797367878; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iS8EY9eId6SEKSpDWyOLV2oGEyFcW/3irY5eGr8umoA=;
        b=WebbK8tQcwephA8iOqDLxG56UxYCNx1t7t2kZp4E7hYmjMHjRHQodudw0p/zPRsxvN
         bNpFE3Q/DFydGtZoOsQQbeZzxfhEeWJ15hh/1fxeAxF4FFQL4/nwCc7tydlB2UBVBADZ
         IaOFDdSCnpOZZl5ssMRjhvUe/z7YXpQyW8oOPiriFdQcDMUy6yb1iLBA2W5dh50zTFWz
         h+MwWK9/jT0w7hvXUMm6bmyVVUwVL6gG/x/oJmVIlkvmEP33erL843NcwMrpQt2/TPhH
         LUZOpf7H/138mU25nrqYP0GpKDef4qkjoUf9FCVSNobBzMRgUtpvvlbc+hgXe3A94Z94
         IulQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763078; x=1797367878;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iS8EY9eId6SEKSpDWyOLV2oGEyFcW/3irY5eGr8umoA=;
        b=ecCBOLLEsFuyqEMgcqZV2lie7Zw8PxnmKARDDUdkj4KeZ9GO7FdHK5UkxykcauuQN9
         t9DnCnBx7Rw8TIZN+vVlMAlKPOapt709U5wtbr7iGSHy15WAMmBWJqsQzefBs1Zg1VmO
         5BbjEKsZ38r6gKZPcZ6iUuwRZZLilbuwBTLtqI2YR0z/UtmScyT1zjj6LAc+xbDL0iNF
         nO8prsiRfceLWOqnDO8uJvDaNMWnfu2RblEOp/O2tAy+t2Us9Tb0qCbTbOqhJ5otnr6v
         Jye7Uq+yui6xs6SxHPlsdvgsx2ivjyr6Vu7NkdblLEnIWKrvz17Ci9UwxL/vPJUHegy2
         J6EA==
X-Forwarded-Encrypted: i=1; AL+hErFbqREQb3rmcAmIahd/cM1vLnBXmc8l3k7F7u007rWC6AMEvE0XDWrZbF54UaVQJjr68Tf9rSQ4vSorSRWttW+W@vger.kernel.org
X-Gm-Message-State: APuU4Z/KBb+rZNWM6qakVJsONAQXjh2WOfBwyI4SapP2xue6jbsq5xtY
	iAihW7ezrQmmXVV2s/Lt4XPvc5KYQDV1c5GLhwL9iIBTa2/DXhYg7xVmZNUtRt6ajT7pqEzcQ9U
	frQxamYlhnw==
X-Received: from dlar19-n1.prod.google.com ([2002:a05:701b:21d3:10b0:163:a42e:b837])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:204e:20b0:189:d6bf:7eaa
 with SMTP id a92af1059eb24-1b5fe82bf3fmr288986c88.16.1796763078071; Tue, 08
 Dec 2026 12:51:18 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:50 -0800
In-Reply-To: <20261208204900.2063768-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208204900.2063768-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208204900.2063768-2-irogers@google.com>
Subject: [PATCH v3 01/11] perf build: Track dlfilter compiler and linker flags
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
index 9091d4423dfb..00ecf01fd4c7 100644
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

base-commit: a8f12b3d8ab070014eb2908791e52381ddeff077
-- 
2.56.1.987.g2ec0ab4260-goog

