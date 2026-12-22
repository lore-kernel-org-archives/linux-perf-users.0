Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962622;
	b=3v3l5zEbf/NoZtXaNZ8ydzLvnBMdK3+H8RYHmwy3j0pW0qVAhpQIwDei2nZ2Akj309u/
	 cMZDV5StoYiiv5hI9k0KerLH0MMPa+jv6mo1ExwwgsCVpz89vXPPXipqbDdT+CvYPMDb+
	 BzV2QIY51gZdcRVTiIMybm2q5haqxVkYlUraD+I+dL1dr+jwAazNN2TeQmrw1CxcMAX/P
	 poCv5v4VguhQciVHuNblvQym2xpYanrGmHLuieH9vTT4SCGWlSJGb/xt0j+sKY6eAVoGo
	 5zQc2gaoSAAbW0q/0r63+JslOpnj4tZb6sBqYrERfdWkFUnWYkeojGkwPcOLJYdY8Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=RDx/si9lt8A34sBEGPfhTROPYJVmZFIG9L8/0t1pua0=;
	b=wg51w8ZF21SV88gsgIxFYvcO+UGXxKLVFzXlbbV6fhUtEherX6uAq2S6n6dv/RQeAUT1
	 9IoGcWQtywFAUZChH1ExvISja2TNN6FuDkfgqVUiZOOYjmMF0N68bzaCDoFU5ID2Ql90a
	 DOMG7oQCudbg/bXSYIgjD4GES114p3i26a0vMueY+Ak1jG/J+22hUzhng7MTHkKNk07lj
	 BHWcMsfR2/7EbEOYqOwLTeRINXNTnJ5EowznBjq6LRHFTb/Q3e6BrIv63B04RP8n/+Md7
	 UFuo1/KCaXq1+gJGa/4B2gM2Y5qd/h9oT1T0nJxXYSnxost6OfjTnfD6sbO2497LqJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIiND19l;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250A8606A69A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250A8606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIiND19l
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1517410c88.1
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 10:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962621; x=1798567421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RDx/si9lt8A34sBEGPfhTROPYJVmZFIG9L8/0t1pua0=;
        b=aIiND19l88GkByaMFwmtfWV/NT2xDDAYpFFEn4Ua9cw8kabydcJUpNHLDBA/nT6XoO
         CABOkj7uIniqa5tzNNnjxLORHP5ZftxOowBXIKyY8W5lBYIzyMYPJAjMaM8/VYjTRitE
         H86D0h7ajIqkin6/6/zJ1HwQFsRY3acPnHn1uevTfzdT5TL3KLoKcSgdtO1rlg3+5F1S
         kFa1G7NpAWEjQfTGgXwh3SW3t4CTwkpA/Ys8ONuInVU8sJphm/w3U6w5CpDrrcCpsgIr
         HvW9Ed13ehPaxbfn8oaHc5ydiCH9Idxgjs/sFETgxVtqOtdXM5m3vo9EUSecIp/zAQIt
         hmSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962621; x=1798567421;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDx/si9lt8A34sBEGPfhTROPYJVmZFIG9L8/0t1pua0=;
        b=Us3go9Ri2udSlAz21H0oV6D0NvuwnFQg97DIzz9Q1ZmafMCAhUiQGcLkBHKKcdLma+
         cK4ch84KRGJoMswZIkCnd88UW1k5nGVOJob1VvgiQ/oMsKVgy8bvWtx2JJ2Vu3TAM0fS
         Jl/yY6bc1PoEIos3AYVqwaB13Ma1P0dmCkL8cLy+HrDBx1kyYJwbHGsNTdR3uWGbLBku
         t2w4pBwvbndlNIYswSxAuwqWFNzoGKPRN6wd9An/EL1CGAru9kZinZX9SW5uO5ZOfdin
         faJAskAHe0TOGpr6cGTCWfcET5JS+A08tYaSPlwX54CDzu8zrALeF4YaZNlnREjbY0SN
         mPPg==
X-Forwarded-Encrypted: i=1; AL+hErGvLojJXP8ooqgsVNbhShY1hGJvrsQ+Ms6dOmBg2p0T09DgHzDb4HYcvmX9gHBUCnDrLwm2ygWKgFvPAenu4AwV@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ3EUftgCfWjbU2KqkT0IodjGRYkotp+tahOmUveJ5QUVTayLW
	dP04QGabUryiYOGsTjQWzUet0QkgX9el7Vs3YMbuio9kg3wIuOLwDjP2
X-Gm-Gg: AZFdTZcerpyiSHOH9XcUoePgAoimRc8TUGe8DsoAqAFkbhgjA93iL3ImEdqM6TzKCzu
	g2E8Vfan5myTIQ1Sd7S/O9NNvvTMAdQoP2GceYHDeSZJ7Qq1Nse6fpJ6evzlaVZb0wgwGn3kmmF
	nB3w34AyfD7FAJEE7bPvnuatb3lojj/61NoAdmkkYMjiVIdjTtxtGaUUNXM0eDZH4vRJNPT8T8v
	OkoO6eO6VHpRortgT6uptW5KM81tlcoNdLq5gPgoJBLDwSDkO9elbXwVpkF6VoQtCXKyucDJxe4
	Aelw3KafMTloiTLX8wm1M/KKzTUlWJBQV9V0x+3kqDMoSJ8tOCox0Ll6sH5mZVelTVegTvrky2t
	qvpqLvsZros2blAbRK9y3nuCqvOwbJPsniCn/YZiqs0iomwln2bxMvw2MQMJ88N67fpNv8u7jH5
	NcXULhXWR4ZbPHBf0Gzj3a7F2SPt4lrSCm1tKf1g8NNT99WbhNLmxycb62y6kZ+1xSV5l9cTESY
	LHza0kzXTXW32tp0wCHfKjSwfVYb7f5SFeR0i4r5s56ke/epMVzL/ZgoFmmoH5LRUrXyq3SHXYf
	Xq3rZA8SWQzrnuqnskG/zSUK74R78I8K28p9YKFwEL6oXGq88nLqSIU8L12ObxXJTiBAt7j+TM9
	PYeIEUqxH
X-Received: by 2002:a05:701a:cc8b:20b0:1bb:cd1b:ced with SMTP id a92af1059eb24-1c9b6885df3mr2269316c88.11.1797962621095;
        Tue, 22 Dec 2026 10:03:41 -0800 (PST)
Received: from BeagleBone.. ([2405:201:26:d876:6e30:2aff:fe07:e443])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm41011088c88.11.2026.12.22.10.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:40 -0800 (PST)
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
Subject: [PATCH v4 3/6] perf dso: Check the build-id of debug info candidates
Date: Tue, 22 Dec 2026 18:03:33 +0000
Message-ID: <d571b1b4-2971-460d-a59f-80fe287f0f02@gmail.com>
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

Perf's debug info search can pick a stale file before reaching the
matching one. Libdw will use this search when unwinding without
loading symbols, so accepting a stale file can drop frames from
the callchain.

In a test with a library rebuilt with a smaller stack frame, the
stale debug file caused every callchain to lose the library's
outer function.

A missing build-id is not evidence of a mismatch, and the search
already accepts files without one. The same build-id can also
appear with or without ELF note padding, because perf's ELF reader
retains padding that the kernel and libbfd omit.

With --symfs, the same path can name different builds on the host
and under the alternate root. Using the host build-id can make
perf probe reject debug info that matches the target binary.

Signed-off-by: Dhruva Gole <goledhruva@gmail.com>
---
 tools/perf/util/debuginfo.c |  8 ++++----
 tools/perf/util/dso.c       | 33 +++++++++++++++++++++++++++------
 2 files changed, 31 insertions(+), 10 deletions(-)

diff --git a/tools/perf/util/debuginfo.c b/tools/perf/util/debuginfo.c
index db188c397d63..c530aa13dee2 100644
--- a/tools/perf/util/debuginfo.c
+++ b/tools/perf/util/debuginfo.c
@@ -119,11 +119,11 @@ struct debuginfo *debuginfo__from_path(const char *path)
 		return NULL;
 
 	/*
-	 * Set the build id for DSO_BINARY_TYPE__BUILDID_DEBUGINFO. Don't block
-	 * incase the path isn't for a regular file.
+	 * The host binary may be another build. Its build-id can
+	 * cause the search to reject matching files under --symfs.
 	 */
-	assert(!dso__has_build_id(dso));
-	if (filename__read_build_id(path, &bid) > 0)
+	if (__dso__read_build_id(dso) < 0 && *symbol_conf.symfs &&
+	    filename__read_build_id(path, &bid) > 0)
 		dso__set_build_id(dso, &bid);
 
 	dinfo = debuginfo__new(dso);
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 98415b1d3336..14c0603e575c 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -2257,6 +2257,31 @@ int dso__read_build_id(struct dso *dso)
 	return ret;
 }
 
+/* A missing build-id alone is no reason to discard a candidate. */
+static bool dso__is_debuginfo_file(struct dso *dso, const char *path)
+{
+	const struct build_id *dso_bid = dso__bid(dso), *longer;
+	struct build_id bid = { .size = 0, };
+	size_t len;
+
+	if (!filename__has_section(path, ".debug_info") &&
+	    !filename__has_section(path, ".zdebug_info"))
+		return false;
+
+	if (!dso__has_build_id(dso) || symbol_conf.ignore_vmlinux_buildid ||
+	    filename__read_build_id(path, &bid) <= 0)
+		return true;
+
+	/* The ELF reader retains note padding that the kernel and libbfd omit. */
+	len = min(bid.size, dso_bid->size);
+	longer = bid.size > dso_bid->size ? &bid : dso_bid;
+	if (bid.size != dso_bid->size && longer->size == ALIGN(len, 4))
+		return !memcmp(bid.data, dso_bid->data, len) &&
+		       !memchr_inv(&longer->data[len], 0, longer->size - len);
+
+	return dso__build_id_equal(dso, &bid);
+}
+
 void dso__find_dbginfo_type(struct dso *dso)
 {
 	static const enum dso_binary_type dbginfo_types[] = {
@@ -2288,9 +2313,7 @@ void dso__find_dbginfo_type(struct dso *dso)
 	/* Maybe debug info is in the same file with the symbol table */
 	path = dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
 	if (path) {
-		found = filename__has_section(path, ".debug_info") ||
-			filename__has_section(path, ".zdebug_info");
-
+		found = dso__is_debuginfo_file(dso, path);
 		dso__put_filename(dso, path, decomp);
 		if (found) {
 			dso__set_dbginfo_type(dso, dso__symtab_type(dso));
@@ -2303,9 +2326,7 @@ void dso__find_dbginfo_type(struct dso *dso)
 		if (path == NULL)
 			continue;
 
-		found = filename__has_section(path, ".debug_info") ||
-			filename__has_section(path, ".zdebug_info");
-
+		found = dso__is_debuginfo_file(dso, path);
 		dso__put_filename(dso, path, decomp);
 		if (found)
 			break;
-- 
2.53.1-Meta

