Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962615;
	b=ra3BtPRpiFuwjaJZsoTk2eAlw/N2umihe9eZDDMqFQVCEeqY6/p1RwQz3OkbbNa/tOp7
	 TsWnY6Rs0sDR6AyV5hv3S4ksnXnXvIcpkyZnpaa2G6aGGNpy2Z3kzp0B3dUS88aMqj9ao
	 rZ0JaNEdRcLil331XEV9TreXnP4xzpPynUnu2hbKf3Y3Ui0KfDaJf4Ps464Y9Gw+nmKoE
	 bGjYKJMViy4EulJnTx1fHUXHUZTNfL2LM3WhqXYIqNU94sZz4JFAxR1kggqLAjE4HKwHP
	 kCtXWsDem5Wat0/KpER7sdWzQqxeQvJrpx/PsG/Mg9jNQzgc5p/N1rxyn8UFQurjL1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=5DipnGWcBckZDStBuUBtyi35GND7Hll3PXZCQmpYDME=;
	b=x83H1EOiFGqFcZJuPzcIZMVsmA8H3YUvbkshnOzTErDTJnmmFaVaxhSpqNHAyO90GhEB
	 R7aJEznf5DjCAHHLEONRCzikPcQGKwepgY740b908rWWv7Hhg1Dkb0JSEgb0VsECq97bY
	 MzACz5J8Qpt9b0AW8sQRzTWg1tRGm3DH3UsW2uKKqOniuVRvMfUaTzuodrzMF0HZZGONi
	 qYQ2GhRW7UIXmLi4ah4b1ZyNMtFgWTIdbenFATWIXXdawz7uGIkUcYBm6UGvpZRpdT4uf
	 9YQgs7+8sRrw2UMYdDA4I+WqmA1g41qYFKBVHC4ZlUSJyXh2BTIWE4+r/x/1wNO0xfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZjvJbLw;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D666F60A2602
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D666F60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZjvJbLw
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2a394335so1379331eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 10:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962613; x=1798567413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5DipnGWcBckZDStBuUBtyi35GND7Hll3PXZCQmpYDME=;
        b=VZjvJbLw24oH5fEyo3N2yobJSx/FprCeED+2KaHhhplmoO2T+tozhQ1EtQH+bltYP7
         d/gTB+/tL4qAhfUczUlza+VBZHyag68eqOYldhyXjKWcLOgs3q8PcNreaJd2LpQTm77g
         QRmIBN3oVTvCzsqsOISYHXVq3Skimkrm8jGBYnzQYf25p7kfIyZwAxbJbrKiWXEZ+vco
         hoglR1Ew2sF6s1VyqabNcQ9glmsfyuQbzWoRZa4Ji9ee6E0/uhH92tmdqlRUXq2OcsDt
         RoKj3IhjDy3qBsBazAqjkGNz/VPzJNUmBPn3J//Noyq8WwQ69WJZLCHeLF+94iZlLYrE
         fAHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962613; x=1798567413;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5DipnGWcBckZDStBuUBtyi35GND7Hll3PXZCQmpYDME=;
        b=CpEjvphIR6KpC2E0WlBSTmCAM2H4FbE9icXmlC7ftjRtz86yqJfqZcSmBap5+XhrC6
         ePujDe0UOI0Hrg294CaI+daFWmj5zzxX5g70MTDFjOOoqibTQohXSFlSAGkU3MO5ZcDE
         I20L0KPE4IDYF7UCOb5KQPAb+ERZzyz3FvSTgAGHe9tRYtWcoJb2JpKE9eVtcK0X7PcV
         GuBzY5uyisX/sm1HtS7XcFg6Tz6d32+I3DRfDa7DkAnqR6GF0hwJQjMNtP4YukFuqCG0
         hik0U/pyciEAxcNl3Wh55HX8LA7ZWORzhllUHsvDVAhBNw/jMA3mLnGNE2GgGsPIkQn1
         XSDg==
X-Forwarded-Encrypted: i=1; AL+hErHRB8x7iKtDDegShb+VcRHeMTlUWlqmY/5eJTIgL8qDL0TlFEmW7i+Mx1vez/FPJtH0r9OCJm8FBB0mF6lIWcZ8@vger.kernel.org
X-Gm-Message-State: AB4q+uHpjuKdhv2aNH6aDAaTblL4f7P8yiWnHpOlBzwJUyZQlN39yLvX
	DFn0eT9T78EnwnWRa9nBFG7NRUnu0aXQ3QGBdGXg6XrKj1UglridT+c1
X-Gm-Gg: AZFdTZenbhlJKVsevzlRwcBNF6qSM7ygYMq6FbV0gBno9yv2tiloOEwTVVSUtDNeYSK
	+M8cEHZXDX+ylOFM+iy5UedbuKK10/gWz02nC7zEUCqdeUOUseqHagViLLKBuz3ZLyb+AcysVid
	0rgsA59utET8KfNBWUCC9a+eoLhXSFF1cZ77BsjTo/YmzuLGrcSXaNWVa7zH18uLerh91xOiODN
	FrbBt4p5efn+OOxvRT3X9lAfoBN/WI0aXy2VK7syyAxGmQjnJkp0r52QxO09iDuT5vSFe4/XLZF
	3MBV8efg3oMK62irUQ1+3F4JDBV1TgOzPJnv10192UNjK4srtSP3dEL17sSFlfBDMWT4YLCzeZ4
	/m4KaH+kKrrmUfPFrGbJlZabLg7uK4xitDFEDSZLDyOPHpm7EONmmVO46tjYi5XjdkXpCx6UZv+
	Ao+Nw0g2GPR0lh7smEeL3VmobKRa4c7YSaXsbrnxd2R++oHA2uu+2F368ae3pf0pi64DR2yq2WC
	dqVbyiF9qNX2cW4bkRnXmJ/YSFKC+MTpYvHx1qcDpeeMFojVYuhJOtMFVJjh4zfCgKFu7jkdWWt
	IWBIS+L7c/AluJO8HZnWnEmH5wg/wOsmtLGzNoSUJsrMRgAQ7mPPKUpluNpGNbru96kWrdbB7dw
	cYsymLXkowY2lRBTvhLDV1iymp4VA
X-Received: by 2002:a05:693c:2281:b0:389:cc57:b225 with SMTP id 5a478bee46e88-38b18231599mr3411995eec.10.1797962612825;
        Tue, 22 Dec 2026 10:03:32 -0800 (PST)
Received: from BeagleBone.. ([2405:201:26:d876:6e30:2aff:fe07:e443])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm34252819eec.22.2026.12.22.10.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:32 -0800 (PST)
From: "Dhruva Gole" <goledhruva@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org
Cc: thepacketgeek@gmail.com,
	goledhruva@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: [PATCH v4 2/6] perf dso: Read a missing build-id before looking for debug info
Date: Tue, 22 Dec 2026 18:03:25 +0000
Message-ID: <34029c19-7ea7-4aee-ba35-5f66b2f801c2@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Mailer: Plainpost/1.0
Content-Transfer-Encoding: 8bit

Loading symbols already reads a missing build-id from the binary
under --symfs. When libdw searches for debug info without loading
symbols, it loses that earlier read.

If perf.data has no build-id for the DSO, the search skips perf's
build-id cache and the system build-id debug directory. The result
is cached, so reading the build-id later cannot recover a skipped
file. The search needs the build-id from the same filesystem root
before it runs for the first time.

The search already holds the lock for shared DSOs. It needs
__dso__read_build_id() so it can read the build-id without taking
the lock again.

Signed-off-by: Dhruva Gole <goledhruva@gmail.com>
---
 tools/perf/builtin-inject.c | 25 ----------------------
 tools/perf/util/dso.c       | 42 +++++++++++++++++++++++++++++++++++++
 tools/perf/util/dso.h       |  2 ++
 3 files changed, 44 insertions(+), 25 deletions(-)

diff --git a/tools/perf/builtin-inject.c b/tools/perf/builtin-inject.c
index ce7562fc788c..1033a985a138 100644
--- a/tools/perf/builtin-inject.c
+++ b/tools/perf/builtin-inject.c
@@ -892,31 +892,6 @@ static int perf_event__repipe_tracing_data(const struct perf_tool *tool,
 }
 #endif
 
-static int dso__read_build_id(struct dso *dso)
-{
-	struct nscookie nsc;
-	struct build_id bid = { .size = 0, };
-
-	if (dso__has_build_id(dso))
-		return 0;
-
-	mutex_lock(dso__lock(dso));
-	nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
-	if (filename__read_build_id(dso__long_name(dso), &bid) > 0)
-		dso__set_build_id(dso, &bid);
-	else if (dso__nsinfo(dso)) {
-		char *new_name = dso__filename_with_chroot(dso, dso__long_name(dso));
-
-		if (new_name && filename__read_build_id(new_name, &bid) > 0)
-			dso__set_build_id(dso, &bid);
-		free(new_name);
-	}
-	nsinfo__mountns_exit(&nsc);
-	mutex_unlock(dso__lock(dso));
-
-	return dso__has_build_id(dso) ? 0 : -1;
-}
-
 static struct strlist *perf_inject__parse_known_build_ids(
 	const char *known_build_ids_string)
 {
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 6ee3d88f5894..98415b1d3336 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -2218,6 +2218,45 @@ void dso__set_symsrc_filename(struct dso *dso, char *val)
 	dso__set_a2l_fails(dso, 0);
 }
 
+/* Caller must hold dso__lock(dso) if the DSO is shared. */
+int __dso__read_build_id(struct dso *dso)
+{
+	struct nscookie nsc;
+	struct build_id bid = { .size = 0, };
+	char name[PATH_MAX];
+
+	if (dso__has_build_id(dso))
+		return 0;
+
+	__symbol__join_symfs(name, sizeof(name), dso__long_name(dso));
+	nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
+	if (filename__read_build_id(name, &bid) > 0) {
+		dso__set_build_id(dso, &bid);
+	} else if (dso__nsinfo(dso)) {
+		char *new_name = dso__filename_with_chroot(dso, name);
+
+		if (new_name && filename__read_build_id(new_name, &bid) > 0)
+			dso__set_build_id(dso, &bid);
+		free(new_name);
+	}
+	nsinfo__mountns_exit(&nsc);
+
+	return dso__has_build_id(dso) ? 0 : -1;
+}
+
+int dso__read_build_id(struct dso *dso)
+{
+	int ret;
+
+	if (dso__has_build_id(dso))
+		return 0;
+
+	mutex_lock(dso__lock(dso));
+	ret = __dso__read_build_id(dso);
+	mutex_unlock(dso__lock(dso));
+	return ret;
+}
+
 void dso__find_dbginfo_type(struct dso *dso)
 {
 	static const enum dso_binary_type dbginfo_types[] = {
@@ -2243,6 +2282,9 @@ void dso__find_dbginfo_type(struct dso *dso)
 		return;
 	dso__set_debuginfo_searched(dso);
 
+	/* Without a build-id, the one-time search skips build-id paths. */
+	__dso__read_build_id(dso);
+
 	/* Maybe debug info is in the same file with the symbol table */
 	path = dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
 	if (path) {
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index d5f7382d4e13..2a47b6002e3d 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -1031,6 +1031,8 @@ static inline void dso__set_dbginfo_type(struct dso *dso, enum dso_binary_type b
 	RC_CHK_ACCESS(dso)->dbginfo_type = bt;
 }
 
+int __dso__read_build_id(struct dso *dso);
+int dso__read_build_id(struct dso *dso);
 void dso__find_dbginfo_type(struct dso *dso);
 
 static inline bool dso__debuginfo_searched(const struct dso *dso)
-- 
2.53.1-Meta

