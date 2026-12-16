Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393826;
	b=HEgOIX11ytGgs2R8bmfJin4YeVguYDypVZG7DQgZIPud3THUn55ADnQBkzR6DKSNEB7+
	 MfEZjSL+gw8GJarJz+NQwgV1F5YN/rwqHQSDu8Z4+stagqGtRrT84ZYXkkb5zgaSGS7zT
	 k46ULdvL5sVi1kyT6+up6ABorZDYY+nEKsbH7ziTVUds3XkvGyC/tPcZFI+qkwsv1bP6g
	 5I9cu2Qi6qqFDyhJLpjj5BXJoVcFsov185sq/ocsZjxX0P6BJ15sdfU5Rc62e2PFJLHiU
	 9CFGWmPfQxS0TJKAYRHk8H/IVAUlzt9JfE3gU/d9mk0OUC9sKyOHX8C6YVDL9cUpLtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ke+mulD2Z+4StNBln/4waQjuSnyECP0t/n35YdsQ4fQ=;
	b=eoW1jQxFLO/C3ZGs4JLg7vXY5krfm+F+i1va9ZpZy23/Rr2mUORlsViquPPZfp/rHbio
	 bASxE3ifjWEM9+LXobdbWNXD0xQrbAphe2QZ3jaWSJi0+jgX5lxvJTCHJGvw7MfV0h620
	 0cKTq63g7p2MqiIG4RWO9fXCnfQm6xmtscp/lJAXaa1MrwUxniNdK6SGj1dT/Bio686ew
	 ZeZGq4l/WPtKBsWXFNHAABCWwf5dupaVaNrfhJOo5L0lbnqMJU7Fpq/xayIiqxEr5czz8
	 6SwMrAfylOX4Exs0BX/5MVso69Wd7OsxKuT1bBHNLCXiPltj8EemsHOs7kTs/V0aN8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgLQg8wm;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B60606A32D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B60606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgLQg8wm
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so3785685eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393826; x=1797998626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ke+mulD2Z+4StNBln/4waQjuSnyECP0t/n35YdsQ4fQ=;
        b=xgLQg8wmdNusNcDT1IaDEZI94Gvz9zQ0xhVlsSTORkE9+W+6gzdSw0GUj/WvWmPXZP
         JmsZW5ghQKHefAqKnDgrwXPxwqRsLvuvkESXbeNFM98m1KKalD3sYy9Tyg/honfGCqYB
         3qhHQesIhZeF8PHw/yA9c/vdlUvPYyH1mxv7GkkNwwAvuTutPKBiJVBnGbyy5L/MSHQW
         6Qowh+QTufV3CNgV4vPfWkin+phEUmtY74/w7IxT1a6fpMv4X/aCGUMIo5Lq0bb7nElW
         6vM7XalENGX4WC8CUv4YMTq8dPVt00i5U/TzsmZ3T6EyoEsj5/DyWsiAECZTEPeJC8nH
         b2qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393826; x=1797998626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ke+mulD2Z+4StNBln/4waQjuSnyECP0t/n35YdsQ4fQ=;
        b=RA5TtSDRHw5HLbrqKDaE2V0+/7JxaPJhA5hk+I5VttyFlGBtmzDmzgb/bcLH97AqR9
         qIb/L4W9ss5ys22tTnXFqlyPxd6yLZ0P+SU5lIqvuiEXZRlFKX7lP1De0I+s3Owy+Iw1
         6mj/pOgeFvRmSGGWcxBaphalA8VTDam7zp1/i+xu7eEDZm80Y6or319JUIh5RDw7iSlI
         WB1pusKxP5ZzQ8mqU2h46pks+ndg3db+MQYlDx3h1rmrQCUypjj/IpdxEHzu3uUszirX
         cdUpn/qIiTL9TmD5ZGMa5Y36OwE8E+RrFolgACnQfl5shngzkTbCDWeB2F4Rq5owMqq/
         4GSQ==
X-Forwarded-Encrypted: i=1; AL+hErESAbFNMmCfTiydhuiNKvjlk4ScHtnHKDOD5p88lfbD0cOiWjK4psMrPagTQbXctZkZdJqcYIWg5s7qVZrYJOnu@vger.kernel.org
X-Gm-Message-State: AB4q+uE11KPSHtSVi6UISJ6ukm7NNhzRwu7ZzybSvm+KpnZAkyqcNUJn
	EvhJXj2NiF2GRvzYp9Z54XYuXe3Bo/Ay/Qdch2gTVbTgnq0WoyUawSTUK5FHnhV74sQa3Q==
X-Gm-Gg: AZFdTZeYxJ2CL1mqlt3156kfWs6ngTrlq7sWFdEXnv1s1ooLXuAXaIy5ZHsRhrrvsJU
	rxTbXVfmfqN8CtG6QyvxR5VbZ6r7z/UdYDPjEqljv0uAcj3ssLmGjNQMm98CI0uRZvNmQZk1ufm
	9P/Le6EdBrj7byX58gOumdYuebB2xxkOujfgF5nSM8O/dIYvlX+vbMK/4W7cAp1BxXlwNtomMW+
	djF6xEiyKeiGcwdeEImyZKg3+5fr9r+G+bR85zb2GflDEhZHCTLjTnNKEHjuy9RVApkUOnO7Qkz
	uJECHmQ64ylizne4lQ5WWiHM5wp56uh+e5JZzPm78g9q/2bgRwAz2wjS4xdmJzqtmYg79n/+Uvc
	HStueuFzNCM3DtIoWmiSZcOSog5JNICPCwpGo3yOYTyS66fASh4nDOGJNC1SXoR6v86B5GYM3mv
	Zr2tG5xUf8i0tnWkjwpDhOmlXim0uaIANWVveissqQo6dsyPYL+Mm+PaVUVLzeJ5HPRMgaec9Xo
	0QrnUYIL0g9MGOPptSMe+BvHWfJmIgV04G7oAdq11SedpNMmlWfsLypPMnvqgcJ92pF0hf9rAB7
	F9irPGVtfnAEhWnsKkeEq18rWw+oNasTEF570fuauZ3Q+JLuz92opjMYLvlYmbShiNh+eoS2855
	N6xPpWtcVW+IEmR0fcvMMrNU=
X-Received: by 2002:a05:7300:fe04:b0:38a:4656:f125 with SMTP id 5a478bee46e88-38a57352a02mr1416705eec.2.1797393825575;
        Tue, 15 Dec 2026 20:03:45 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a65e3bsm8722314eec.25.2026.12.15.20.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:03:45 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>
Subject: [PATCH v4 3/3] perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()
Date: Wed, 16 Dec 2026 13:03:32 +0900
Message-ID: <20261216040332.7195-4-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216040332.7195-1-ljyoung04@gmail.com>
References: <20261216040332.7195-1-ljyoung04@gmail.com>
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

perf_get_pgtable_size() hands pte_offset_map() a copy of the pmd. For a
bad pmd, such as an x86-64 espfix entry, pte_offset_map() fails and only
clears the copy, so the walk reads the same entry again and retries
forever with interrupts disabled. A sample that asks for the page size
of an address in the espfix area hangs the CPU this way. As long as
exclude_kernel events can report a kernel IP, an unprivileged user can
produce such a sample.

Return 0 for a bad entry at every level of the walk. pte_offset_map()
then has no reason left to fail on the copy, so return 0 there as well
instead of trying again.

The bad checks come after the leaf checks, because pmd_bad() and
pud_bad() are also true for leaf entries on x86, arm64 and riscv.

The problem was found with the help of an AI coding assistant (Claude).

Fixes: a92cbb82c8d3 ("perf/core: allow pte_offset_map() to fail")
Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
Cc: stable@vger.kernel.org
---
Changes in v4:
- Check for a bad entry at every level instead of only at the pmd
  (Peter). Unlike in Peter's diff, the checks come after the leaf
  checks, see below.
- Return 0 when pte_offset_map() fails and drop the retry (Sashiko AI
  review of v3).

Changes in v3:
- None.

Changes in v2:
- Split out of v1 into its own patch (Peter).

Tested on v7.4-rc7 (same setup as patch 1/3):
- A root exclude_kernel=0 breakpoint event probing the 128 espfix
  slots: all probes return with code_page_size=0 and no "bad pmd"
  message appears. Without this patch (v2 run, patch 1 only) the probe
  of the populated slot never returns, the console fills with "bad pmd"
  messages and the guest stops answering.
- The same event on one address per kernel region (text, rodata, data,
  direct map, vmalloc, vmemmap, cpu entry area), without KASLR: 4K, 2M
  and 1G sizes are the same as with only the pmd_bad() check of v3.
- With the bad checks in front of the leaf checks, every 2M and 1G
  mapping in that list reports 0 and only the 4K ones keep their size.

The unprivileged case was seen on v7.2-rc5 (uid 65534,
perf_event_paranoid=2, exclude_kernel=1), before any of these patches.
With patches 1/3 and 2/3 applied, only an event that may sample the
kernel (exclude_kernel=0) can still get an espfix address as its IP.

On x86-64 the espfix pud is bad as well, so the walk now stops at
pud_bad() for the espfix area.

The walk is built for x86 (32 and 64 bit), arm64, arm LPAE, powerpc,
riscv, s390, loongarch and mips, and run on x86-64 only (4-level
paging, no SME). alpha and sh also compile it; I have no compiler for
them.

 kernel/events/core.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index a7b6f42ed..e2705d68a 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8725,6 +8725,13 @@ static u64 perf_get_pgtable_size(struct mm_struct *mm, unsigned long addr)
 	if (pgd_leaf(pgd))
 		return pgd_leaf_size(pgd);
 
+	/*
+	 * A bad entry is not a page table to walk.  Check for it after
+	 * the leaf check: on some architectures a leaf entry is bad too.
+	 */
+	if (pgd_bad(pgd))
+		return 0;
+
 	p4dp = p4d_offset_lockless(pgdp, pgd, addr);
 	p4d = p4dp_get(p4dp);
 	if (!p4d_present(p4d))
@@ -8733,6 +8740,9 @@ static u64 perf_get_pgtable_size(struct mm_struct *mm, unsigned long addr)
 	if (p4d_leaf(p4d))
 		return p4d_leaf_size(p4d);
 
+	if (p4d_bad(p4d))
+		return 0;
+
 	pudp = pud_offset_lockless(p4dp, p4d, addr);
 	pud = pudp_get(pudp);
 	if (!pud_present(pud))
@@ -8741,8 +8751,10 @@ static u64 perf_get_pgtable_size(struct mm_struct *mm, unsigned long addr)
 	if (pud_leaf(pud))
 		return pud_leaf_size(pud);
 
+	if (pud_bad(pud))
+		return 0;
+
 	pmdp = pmd_offset_lockless(pudp, pud, addr);
-again:
 	pmd = pmdp_get_lockless(pmdp);
 	if (!pmd_present(pmd))
 		return 0;
@@ -8750,9 +8762,12 @@ static u64 perf_get_pgtable_size(struct mm_struct *mm, unsigned long addr)
 	if (pmd_leaf(pmd))
 		return pmd_leaf_size(pmd);
 
+	if (pmd_bad(pmd))
+		return 0;
+
 	ptep = pte_offset_map(&pmd, addr);
 	if (!ptep)
-		goto again;
+		return 0;
 
 	pte = ptep_get_lockless(ptep);
 	if (pte_present(pte))

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1
