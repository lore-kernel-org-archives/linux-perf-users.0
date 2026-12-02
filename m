Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212763;
	b=PKPFJ2gLkytbyos+q8tfFREqmoGPlDxuFFLYHjOOz/F8LYXlsgCdLLjwy1wbxLJfNxnO
	 WkA0tQ31tnxBBzoHdFLO9jB6tW0HuKhG/uz8BYy1va9R1mFBA4WzvTdocNXdUY2n7mmF1
	 6U0xwxH+NvDxgSBPKIYduuAsCDJ9u2s9TB/Sg6unelHDyyitbtboGh5aKLXVRGTGjOFrZ
	 Ay1G4WFDGgLbZbgIG5r4R2MGbBTGOwrIzxX+P+MoRozArwp7JHiAefVQh5FmTPMwgiBFF
	 8SG9IAx4FppO3mhIs50gYJbfLv3AWPdNke6e5bsEiFTPgDrdAXH0hwM0CAbQdEfqWzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4cRncnlYcsrmwZlsYFuytt92AfjapdUAP2suCpmT+UI=;
	b=J7JVptx1kb0nj5WmOiiHN79CAR+W7hhK7AKzEb1POtWbYqtQqH0AjhTcmxCTfSB22x8r
	 WlTs2RqnlLF+jfXtILUDFcMtH9s4ghdbM9nYjG1xDgx+clbRNpA8kfcjCOHCNR0k272hP
	 XslkRpgTrM5/yKOW4gOrDrVKJB2cxpIs0FcY5GpqvihU2vVArTwGDmcgM/vf6FiHWPL9F
	 1J5xx6L5tRHKNb9WthaBQwglmW6YT49OGVsu7DOvNatXdCNboMrrIiLcFWx6stlsFUgM3
	 hOI3sYHfKInEU2kHEWIQq7ZktMflmOqVaLyKdczeMmRyXU5LrSTdjCaQbnIdnARNveA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsuUUFsA;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A64F606A330
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 11:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A64F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsuUUFsA
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso6599028b3a.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 03:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212761; x=1796817561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4cRncnlYcsrmwZlsYFuytt92AfjapdUAP2suCpmT+UI=;
        b=DsuUUFsA8pCJ74ANTkvsVC4a5oXMgfjkXMGMf3L2lrLoBVDswtEt5iQ/BqsBpl1Hwf
         spKuNjzuDR9kd9cEKMvWtuWO/dfFTOKt+zPixihkEzO2lljM+YAvzCutr2xY4TXlEYE7
         HeUVXf9IL+Z0v1PUSKSEafsoY8BgZxX7guIfjrBac51anzDQHqSJRxq6nq10fNL0P/Pt
         Qr0ks0bgULjr4M2CSzNsuqOtqo0Af7q/HO6rOdInxOcb1VjkQjw6aolyG1IH8EEpWcen
         y+3o1fipnUbsiGyXniE7fvRcUgvB29QqBfgYCCzwxNWQvL+rblJk+kCG3nh0xxJCTdzc
         l/Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212761; x=1796817561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4cRncnlYcsrmwZlsYFuytt92AfjapdUAP2suCpmT+UI=;
        b=WfnsmH9IdvMSMJDGpZgj4cOEeVKIi5lOOGr5bIwXazHvjB8brxQhTRA+Rqk9ZQNpIM
         P/gvzXLRCRN5LwalFuYMcLkZgIqNX4Qox2ezFeVSeRWEw9+VBk0/jaXU0zPTR3lQOVQq
         fOxHg33rmhz59hylNlCfx2YGZQfqy+yIVNQDQVpDZZqevFjvvQGsGu6JuHYnU0BNhgS6
         4FoPptFRYaxX6Mw16QTfITc0OuA8OCbMuP4IMj4rA3tE9t03hpVKyDhC3byynUNdzece
         AURxyJKwlsons+ke6zimXW6fSpGCPMO5aSSsn0upJaxbpcAQbSVVqnNE7oV9cKpTkniW
         fF4g==
X-Forwarded-Encrypted: i=1; AL+hErGGObz9CyYvGURJjyaC3pqjQs5dLXFeltLWVznuLyMEVv58NyytVJAWS0iwzEzP7hkLRx1UZ3SJ3BE91NmBJtDl@vger.kernel.org
X-Gm-Message-State: APuU4Z9TZ/nBv4kCYhhdPOmGUS2WnglDOvY6Mx5F0p1JK/VNYnc7Bnv2
	scSWm86ya1SmMb1gHGBspC4N8gp1MV+ZF/y0joewUldylqGdeX52Kna7
X-Gm-Gg: AZFdTZcpemPC6qfN8PJ2X2kQLxiUzINRHr+ersre2LPZMFyCM88sMGFdEiUJwMk0s3K
	EgOfMmxxXSIDyA7lIHJpem2nh8hR4ar8zNYlaqKKTdoDL+0S0f2Pc2hcMZUE9LH/+Utg3/uI7/l
	HoVGM0tdW70iC3zUvIrsCQgaAdEcgX7ffvwosEXvE7mGYfaVILlLckuI/1Mh0tdegnslgqnp6Lk
	+9TFZ0ahXM8xLnfCtBGyKFYkoluf7yD3IVPunToZRJuxq/jg/kcZLNQ7vWerJp+yp8kMtAOG1b1
	qvQcgnRtJ5oC82UBKQ9ltIK3BLmAEuaL24INx3ICAA4O2zJ+jATFM6EsAQb7P9Nc7s4b7g+WsJ+
	JR3ITgKTF43PpiVjub8bjehlmVBkX5NPLOucn2K63poA2stPaAc21lBr5buYh3KKQmmVt6Pi/NG
	5QDihAslWtGDZEiBw6C5PKzp7bA6ri3EeHRzOkX+fI1e5M8J2ocPzPIuNSZYzKDAB/tzN+jFFt5
	41vpgoEoj15jOC3K63ZzMT+J63Leesu6iMbQbbGDGI0EsoX5A7uRovtYHz6jB9wVpNl14MwBRmS
	oE5f+5eNtVAi98ltjgZepB+jaW5mqFqsui/rnRMtU3TO9A+r1+Vlb7+U
X-Received: by 2002:a05:6a21:62ca:b0:3e1:9071:acb2 with SMTP id adf61e73a8af0-4014e35c5a5mr31186547637.33.1796212761296;
        Wed, 02 Dec 2026 03:59:21 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d03adafsm22410362a12.23.2026.12.02.03.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:59:19 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org
Cc: mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()
Date: Wed,  2 Dec 2026 20:59:02 +0900
Message-ID: <20261202115902.586760-3-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202115902.586760-1-ljyoung04@gmail.com>
References: <20261202115902.586760-1-ljyoung04@gmail.com>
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
forever with interrupts disabled. A PERF_SAMPLE_CODE_PAGE_SIZE sample
with an IP in the espfix area hangs the CPU this way.

Return 0 for a bad pmd instead.

Fixes: a92cbb82c8d3 ("perf/core: allow pte_offset_map() to fail")
Cc: stable@vger.kernel.org
Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
---
Changes in v2:
- Split out of v1 into its own patch (Peter).

Tested on 693c2e04e3f1 (kernelCTF LTS config, KVM guest, AMD host) with
a root exclude_kernel=0 breakpoint event probing the 128 espfix slots:
- With 1/2 only: the probe of the populated slot never returns, the
  console fills with "bad pmd" messages and the guest stops answering.
- With 1/2 and 2/2: all probes return with code_page_size=0 and no
  "bad pmd" message appears.

 kernel/events/core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4c7f173d7..dbede0eab 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8710,6 +8710,14 @@ static u64 perf_get_pgtable_size(struct mm_struct *mm, unsigned long addr)
 	if (pmd_leaf(pmd))
 		return pmd_leaf_size(pmd);
 
+	/*
+	 * pte_offset_map() fails on a bad pmd and only clears our local
+	 * copy, so retrying would read the same entry again and loop
+	 * forever with interrupts disabled.
+	 */
+	if (pmd_bad(pmd))
+		return 0;
+
 	ptep = pte_offset_map(&pmd, addr);
 	if (!ptep)
 		goto again;

-- 
2.56.1
