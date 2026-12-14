Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223055;
	b=VIukxWq7sdzbDf44Aj4VGXt2VOVhppJutPWAgnAaqbCNxAWfN7JGTues1r2LiDUzpDSl
	 opSrGX0pE0E0KbsH0juaVpiXTpMzK5QaXoEBNjX/XvUrUhncl33xVW25x0pDvNenNz9bR
	 oEtJDLB5COG4AZ/dMgBWbDxFprrIJYKWy8QdlS/1Dwvh0Q2UidyyHWhg9jaq4pvcy7xWl
	 newI+1ZcTE+GTgwZi69+Y8Xeiim9dr55SDNGjbfEmwkszK6eXpEjghty1oGVHXfgu6lAH
	 DATfo/tF775XRh3/i9q2UrDEHA/wEbB8twuyLxzvDXy7sv8oHfJviWbaOI/yxb7G5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3ieATOhQR6jw5ySAaIC/PSMjRjDCJJPKEW11IhsBen8=;
	b=bSda4wwPHIKo2G0YtxLN7WrSWeXojyFD+eyItK4VtNS7j9w6O4gbcsluAtQn56jq/2Hh
	 2nYHs/KzQG66BbMbXI1JtYOJ9itOnr5gS75Q6hp1kcDHrNxTbEZWkeKIYqjFw6ocA4Odr
	 tj4r9pofmyvO9n6T9+7qfZ05BNB4SGLfgj35JzxLDLqmfBOQg0RwV4wbip/+F7pyuQIZu
	 CkbSStQULWrFKfvsIQzs0aqXv+fa2LThDr6mU728iP7I+hPuhXU0M2dKXFIn8ky2TObmA
	 CKG/6JD5bNtxjZTDBnApFmqgTX0nfyLnLgqinzo1bWsFDUu/lPW3t0zyf9f1rpvk/kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvPrPcfE;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B25606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 04:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvPrPcfE
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1897442b3a.1
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 20:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797223054; x=1797827854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ieATOhQR6jw5ySAaIC/PSMjRjDCJJPKEW11IhsBen8=;
        b=KvPrPcfEviCNh5lF48teYT6eYcr06yDcV9i91BJ5GKaMRgcYsyTQdD6UzluClkyfTx
         4cKaUm1gkRx0OmC/PH47P8hdYHbHF+Mt+eY7JFdlqh+6BUFw90vcZr0tmj7a5tFo+aSv
         y5LH1KvRFBkgr0R4lnoD7SRQCxbs1DPcCDJltk/cexLFP/sfXBLLjyq3K/HfOUUrdm1p
         7mEbg5fPuBqrfSuWq+kLJ75xRicVwnNFvgSwGGnlIHeWBePh8IWJpPqxISqSkb7OqG7E
         kV4/pxMIr+Rr4/KgQEt4JiEkji/eBtwjb0Hm813OEgsDIGxmm8auWdnqwIpQQCz+fJux
         URdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223054; x=1797827854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ieATOhQR6jw5ySAaIC/PSMjRjDCJJPKEW11IhsBen8=;
        b=pJO0lGTE1dfr9HEoyMo/LXmgk6lQRUWztFR3+WZo93Sfwb8omxVaOWTtzhDR4wg8Dh
         UgcEGlHyuIArDF2UORZjGjn1HrmyfYYpNOXmBhJK5Rems1uLoHaUouI/+azYBjkIsBU4
         H8HCU6SI1ymmnZkw2dXbGeGXm7A0vl8GbOpVXIx+kp12OKmYyPkxkDqeVdKmqQy2brUG
         pNO+84n/6mv1PdMeXTytB5zBU0KXdelpLIlM3JJ4FpxFKAXrckR9Hi4bcGq/2GWzrkHY
         WZgLm8GUpML80sukUZGvtcGMXYL4cPKO8LDRJZ60lpJE618tlGo0YEelxIFzbT65qioe
         bdIA==
X-Forwarded-Encrypted: i=1; AL+hErF0i56eoFYls9iMQNKWJKObcgcIwKqH5HH7QR1Df42MJTGe4l4Z0ftIevkd5bIeLAcPWWapszGQSBYQs5oMF/6D@vger.kernel.org
X-Gm-Message-State: AB4q+uFi8wk6sxrUGZdWZU5l+bPsvqev70W0iCACuKFtc5ec8KZ2SJL6
	2aYnMfh+Gj3+tdDO3UcQdfm0amFcunbNfxhPVMdHQsl4aLCV9577p27W
X-Gm-Gg: AZFdTZel/wVOiX/kn2c2nt401+aqU/DrK1Yk7+UrpgFC3g0UI5a3TufJhro0AE2dTXI
	YF+6yvKB8rcMVgvy3X35uXOpYJSai8lUCfLOPL5Naz8p2iWdB+lULVrs1MXOlHb4crmoCQu/q6t
	oJeHm+NgcLTUL+nMgtMJW76hGo74q+Obl7jYFseQzKA8/Mx0mGJuYF+DLn7g4Fw4+3I8wLtu4n8
	7tQa/wkv6XjuvA+SPlubzdHlc6rQKaujeoueBv/0I5axduMdvoI3A2Zbu7D9f/HkqLXV1iuC1ZI
	zEo3xjIRfxhPb9qQaE0DVri2mYkZd5Ohbrta/5Jqoywj6r7VwCeZEMkTA5Nrn+1zuiZ/VmV0Ccq
	GeAEwMmQJ0OVmLAiO4xckwKUoTuFcka7jK1u0LP5coO/0YQ8sKICArebboIViSibPybUw53TOtV
	obCNTAWqDRHK2c69WtdiClOoQhUurLBMYN3xbW7b3Z15oPZGlUfzlhOzZwcfm+xOl5Z5gHRSgas
	FHVLhGh8d0CaPce6pQ0mAoKaJAQDPiTFWZN429Hvk2ccza+HpqnDWCLADzDe8BQfaCBiw78JZT5
	JxOA0iM/iadi4lqUVrH64lT6iAP3iO0OFETJUfH8ZxVgkMtQGtEh+vz46CpyPDugFtbf0OTpcY+
	CMQ==
X-Received: by 2002:a05:6a00:4f85:b0:8e0:cbfa:350d with SMTP id d2e1a72fcca58-8e9e962304bmr3732984b3a.26.1797223054280;
        Sun, 13 Dec 2026 20:37:34 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45a3cadesm2369044b3a.57.2026.12.13.20.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:37:33 -0800 (PST)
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
Subject: [PATCH v3 2/2] perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()
Date: Mon, 14 Dec 2026 13:37:22 +0900
Message-ID: <20261214043722.109440-3-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214043722.109440-1-ljyoung04@gmail.com>
References: <20261214043722.109440-1-ljyoung04@gmail.com>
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
Changes in v3:
- None.

Changes in v2:
- Split out of v1 into its own patch (Peter).

Tested on 693c2e04e3f1 (kernelCTF LTS config, KVM guest, AMD host) with
a root exclude_kernel=0 breakpoint event probing the 128 espfix slots:
- Without this patch (patch 1 only): the probe of the populated slot
  never returns, the console fills with "bad pmd" messages and the
  guest stops answering.
- With both patches: all probes return with code_page_size=0 and no
  "bad pmd" message appears.

 kernel/events/core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index b8f6f81e7..2ba548dc3 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8709,6 +8709,14 @@ static u64 perf_get_pgtable_size(struct mm_struct *mm, unsigned long addr)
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
