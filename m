Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620135;
	b=bnN6aWFlEtyaQ+wVzm7UIaJbXBSL5t2yNUYYbYY4uwfJEmqU9NfD++tI0vYGNH/7T/Ce
	 RtB+XKo93NGbScA+kE0ybRuI6bK/VVEwYO0wKjkloe1loe9iJvouFiiP4KO91jmk2M1Bp
	 4YG0na+jDNbJPjmuukP4lc45pSx0qUFRNcLjGOMdaHuBWKfhVoQydgseI8KgJZB80E38D
	 d+iYjTj72HYaXvapYyalTt4ymt1Xy+4NiIu65YecUZQ6jPoTl93Hp+O6W+c3SULohVbAp
	 qsEcawfoPDWt3b11UOY6F5RMmmqrD/PRmpaC+ApcNnOi+W8x/4yTHeF8RLHxZetdX9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cHchiUVbqxvRSbxwDTNUuP6OHnzWYnE5KSGJlMXOs9I=;
	b=4aQn+COAKgQJndLXT6SCxrmW+cMt5DZdG9P5u7tFoLL7z1IwKRTcL4lkTaPRvuo7oBMs
	 Ft34KUbFVx3Jv3RDuU4kKlLbJVlsxD8OGKPbOsRvGtj6ybEKlcfZaQlxOh+2XE9QCHF8h
	 WPgwqPL9u4G/c1kkL7LFYUAlIurE/aJqCTqRI6s/A/gWi2JgR503H5e4POlo1GBm42AMH
	 nPMRUIB8IwnUP3eeccYbBaKuXk/E3WmsgAPFOFlsIAAfs77dfgrCGBbbdLuEbvqeMdcdo
	 9oTSK7zaFXcqbF1OhnvAEPaG/MhHJ55SLk4RWQwQ86Uy7j7m54gs92NcPlMzBATrS6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RUU27XL2;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EED8606A683
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 08:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EED8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RUU27XL2
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so16536484eec.0
        for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 00:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620134; x=1799224934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHchiUVbqxvRSbxwDTNUuP6OHnzWYnE5KSGJlMXOs9I=;
        b=RUU27XL29n0fDGSxGFLNFhI3U0aGNOYymHUZ/p2WSvxesg9iQoqBkdQYeDocNTP/Ih
         qpMhX88Raid/X2Xent3MKO1PXeFrRlpROUkN2hS/TwNi64hcbFZ/L7xg6udW692JZcdQ
         VRJDt3BpHaTWhjxYk5bvxM6/xxBYNQOtXbHnF29nBYOJd/hY4KkQS0Db5DOM21jEB4Ki
         SGR8+H5ceu+F9e8xF5Z1fiCqbGYus7LFmk/hPdC8a6gLAlpvqepQC8pGA1SK+TyW1wGA
         nupU1NZ1fda+gJXpDV1PIzbcrcSuO4pRr3LgqDtG98wPY8mGy1Tesk1fgTrs8D4hqlTZ
         NtFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620134; x=1799224934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cHchiUVbqxvRSbxwDTNUuP6OHnzWYnE5KSGJlMXOs9I=;
        b=xA4yhCmaKzBT2GtdUSKr/iGedXhUVMIWXLaSLi9bxoFf+Wjv2ib2eqHP2Ic1Q+rz1Y
         Hyp6gA42cx73MhUBELaPuUxMBrxT47sxLczRxgxxjgUMv8NCNXo18UPSAvp0XpZ8/Yii
         Hk/NITI+9lc4umVCFgXMsNX/wcneStYK2W77NJC14Oqy4d344M9vr2xtVhVzu38vUr9X
         CKcsCycWo+akAPa4UKnsRrh7eXrErfrHKzndu8AWISvY/7UZQuRKHoDOR9pq35ITy3q5
         TViFI4jNKsh3aU45ggSCjhsjvX/xs/ofzC7JNNOMp43dH/gMIigywGRN03kwjCdLaVvC
         eDNw==
X-Forwarded-Encrypted: i=1; AL+hErHyvlyPIzgwGiz2f9E7aESqWcwxAuUHEmFTG/iAVN14Y9QPUa4RLZgptvBGWHDobhLdFHVPGEnGRHoUQtio/MFO@vger.kernel.org
X-Gm-Message-State: AB4q+uFwdP6hAThMYUturSB4yDhx1dmTz/T6KtXSg7HDNrHf0DVtuJy5
	bhPit0r7Fu/ypJptT9X1JXmz1jScA4q/aNaD5echDMlThHGEOTjaHmNXqijKE43GLk7F/3CRkbN
	ZyGX5
X-Gm-Gg: AZFdTZePPp28p1bsxglqoFBRpvgLQ/A4w5PrOla6YiLs33uUdKpd5yDTFVXiOb0M/jH
	z9sa+FJcUc22CuRmPmV1DeZNZx28X5rsU2oEEpr/yx8e7nNi5qpJjYCvTX6mBOhjdFSD+ha8Pds
	f6QfJmzw9iYWxkk4SDUxp7iRnOvsgDDz3rq+puWNgNyInAbTi1TG0090clen0Z0PaywceGM5NTm
	zDP3dR72BFkXzVXMiELtzomo06c296gQZGpQABbTE9k1ZWsPN/l6I4T7+WG45+0q6eNJItYrJsu
	4RqZ8nJ7ZLPNpOcz4FbpWPFZOA9T4/f86qy3gacuDeHXifMDdeZXk3MRhuRTVNzi0K1HcGpMHOV
	Fgvh1TUDDYLqTbP7i2jDVPhaFrFRdFdMFJjX2mJrRyZyKR0UNwIwnw9Z+hi3JGoVC8heEdqg8r0
	unYQ/4DHIYXYJ0DSpsphmw2gNYVclGgF0HLFsK8hHGTZegeUt4sNFMd5T3YQY79sgncTGerWFLh
	AD5jUljtZjAvYFVdAUaatrQextCWvQyGEceDbfBK51XA59q6TtSIk1MD9jH6NjqKgaTXGI2J8IX
	QXgPYEJ8iPGAvgk09sRcWStdtKGFUkQ+s735b1/BCf431VjPQmnwU90a24f5Ijs3uuakWsLv8zh
	6W+LWPm3oQkA0OtQPm/JkTSSY0B6G
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr23710916c88.28.1798620133654;
        Wed, 30 Dec 2026 00:42:13 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:13 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/6] drivers/perf: riscv: Restore event state on SBI START failure
Date: Wed, 30 Dec 2026 16:41:56 +0800
Message-ID: <20261230084153.81032-10-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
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

riscv_pmu_start() clears hw.state and sets prev_count for the next
period before asking SBI to start the counter. If START fails, the
counter still holds its old value. A subsequent read can charge the
difference to the new period.

Restore PERF_HES_STOPPED and PERF_HES_UPTODATE on failure so that
subsequent reads use the saved count. Enable user access only when
the counter is running. Treat SBI_ERR_ALREADY_STARTED as success.

Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 2a86bb4dba34..e106c24524d8 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1170,9 +1170,12 @@ static void rvpmu_sbi_ctr_start(struct perf_event *event, u64 ival)
 	ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, hwc->idx,
 			1, flag, ival);
 #endif
-	if (ret.error && (ret.error != SBI_ERR_ALREADY_STARTED))
+	if (ret.error && ret.error != SBI_ERR_ALREADY_STARTED) {
+		/* The counter still holds the old period's value. */
+		hwc->state |= PERF_HES_STOPPED | PERF_HES_UPTODATE;
 		pr_err("Starting counter idx %d failed with error %d\n",
 			hwc->idx, sbi_err_map_linux_errno(ret.error));
+	}
 }
 
 static void rvpmu_sbi_ctr_stop(struct perf_event *event, unsigned long flag)
@@ -1786,7 +1789,8 @@ static void rvpmu_ctr_start(struct perf_event *event, u64 ival)
 		rvpmu_sbi_ctr_start(event, ival);
 
 	if ((hwc->flags & PERF_EVENT_FLAG_USER_ACCESS) &&
-	    (hwc->flags & PERF_EVENT_FLAG_USER_READ_CNT))
+	    (hwc->flags & PERF_EVENT_FLAG_USER_READ_CNT) &&
+	    !(hwc->state & PERF_HES_STOPPED))
 		rvpmu_set_scounteren((void *)event);
 }
 
