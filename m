Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080481;
	b=yE+5GDn4dJ4fIRo/mACBqyIRM4XXkiX0BPnybzpk4eWYkayp4TfNtDGdN69empV1xr4C
	 iFoOE1HnPoXI8EXe8uDM+fe4gHINPo/+tXhcTy0J24mYYJL2lxV3psAzi29Jmssrti4iM
	 IOsHbEJCml7bwQfVIwE0riIUA45E0S4IkK083rUiGrMv5TkNBQ4lXT06Kknr70YI3UfL7
	 /RWzQ7TwBWTqu+LogRH0eZ+f7Oaz9nu+w1MrczuIfeuW4f0fZedM4Yafn0R03nYo7wLqX
	 1pM0f8ebp+e8tH/as4bq2hg3/sDmHPB/ue5aJVwqMi/V0ylK9ACo5qrq5jK7dWECEgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=;
	b=WeEc9fRf1Z6By2NobWRr0jgCbwmtDLj24ACn4qaTDjsZBYinFVA9tCaR6nU5UDtVG/RB
	 eZluNH0EuQJRqljzEjK2OmlVKOGUK9nJpnR6216P09e+O1L0tDtSfAKl0WIdtkiICVGwK
	 aJUYg+lVb13hTDFKWMyRRCvE5CgFpb6Y5jOrGVIxzZtdyCqFOh/9Q1Q2Ys4yKU/x/4QlP
	 Qp2hi1f89t6AHme9UWJmR0IdkrEBfW20vTZGZ5fhxJibdfszyxoP3SV1ypjKWt1eNNy1r
	 eJmLWpaNHJmCZoa4ZuoaV3PkrlSes+ERntO3LaBoC9GWbtJFISjvraVSVYmBTodb9qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkSzi9Pg;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5643D606A336
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 02:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5643D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkSzi9Pg
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b931543721so1436066a91.3
        for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 18:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080481; x=1798685281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=;
        b=WkSzi9PgCt6/BIUGXFFT89r5VetlzS+YWvzNgac+LpTKTREWsG8/B8M/r8XmZg49zN
         AaqjFOmN2EikhH/aaRe6rff9F2euRLXoAZTBFYMd/7oeo58XNmFAizH1qxYYFN4rsCc0
         6SUngcv0yFTCdk1jvvFPb4YMJfk6/EJTaO8mb8fMgFEAFqYGH+kBYPPzKL/K7cuITgks
         eInE3/EyPKRz2tmXboRq9B5W7fGO/NOK56aG+QguStcJ27dqAwDP4ipUN22JbkMheP7+
         wlMnGStMqVlktOzP82bAThv/SZ9wJv7YA8FicOMXTmTn7QPLTX5Bw8P6FtUbSiiOYbkQ
         mLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080481; x=1798685281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=;
        b=fPo8JQ9qiEMFYRx80PbNJN1ic05qxXPPP3d/FE7YWHnKWQ5vJr3iFBbEsmz0p7T22N
         i2bqCxp3P3w/yKvzlvAba+omGpapR6G4mMRtpFXo3g/NtITDw8RoBcLR4+m+9VWdcHeU
         GTPhkvakL++PD1oDLujfb3wviI+TiqnOifluN6kqrqA39qtnih9lUGbuXrMq/QkL+X4j
         RSBYNW7HCLUy/nOQfMlm+rLIVbIb2BXJo+Xxw7SYgTBJqhZ2aXvkvH5+qK6UvxwYl/LV
         WKKTeyPCx3W7d3hCj/KFT611Afucythooya5Qw2jzqKToalWNKi/uEJdjjVJ/ZQFOHb1
         aDZA==
X-Forwarded-Encrypted: i=1; AL+hErFYyw1zDcYC/HpqOcIFvRK349Dnref01rDecXwogCZoLykWRsUYf3FNH8FyaVafUVdyV6HPRNUiGJMIt7sCI8xA@vger.kernel.org
X-Gm-Message-State: AB4q+uFSKsR0VpDgAGnZ9uJ1ZlS32bdnMnrGY9RIRkavxgIq8jEEISB8
	H88iiYk3+xv4GQ3XTzuF+28VwIm1NN7lukzh0iU+6kgCwXwovLR7vDGg
X-Gm-Gg: AZFdTZdZ/f1qxLNHEZ1GL+PISUAVF3wnnr5DJI7qC0eUEGu6YqGei/tCifeDMknUkk5
	1CLs/9eENx/t4gTycKQOHNEAumiQBINNyG/EuPsxz/boCvzSFS1465RZG3diHVzQlrqKzb6X98v
	e1lfdL1FLEh5DKVjS4hQYw03OYDfU9MDf/qlZ869v6ZbJrH90XD3ANJ7/EO1Ks7ImTnW4BmdXUu
	GBrygIbm1m/xIMRJWn3aWhkiKSFA9nRIQ+mXnShYgr5wm1V/YNhomejUpq1EJ8VkLMw5bj0Qw8U
	BGNoREKoWSjEe3NtNbz3WGj+ni8q/qUazLvzxtFj+OMGmVuq6wiI94vSTjJIxszhbjpA9Yemdij
	ifCoNy2+EBmwwlYg4h0lNyCgbrwytVsL7McrLFhmNxSANj/ouvd/FMsm1bg87gwDClj/SPNWx6E
	offWk8g+aP6nluFWiD5oNMeQVYs9XDTpbw4YVxP1A2wz/Zl+5hrXp8QFGcBiUzTrIGMQBY6gCxf
	/8f3ODI4SydZTfp0UlQTeg2aUlSQAY5RmA4pduGFocYmC7MOPqh0XJSuaxJB1NHZJH0qxk4pUru
	qAHzRxYQSyq39sSiJOiOcxJ1aEtfAI0fd7C7eNRzmp5c7c40e3hwzCVG+aWqX6CIXOO9tvTuPB+
	PMt1Sc0z3RDtQHehvGlKHfUM=
X-Received: by 2002:a17:90b:1c91:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3bbbb8e30d5mr6392610a91.58.1798080480534;
        Wed, 23 Dec 2026 18:48:00 -0800 (PST)
Received: from [127.0.0.1] ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm20908486a91.13.2026.12.23.18.47.53
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 23 Dec 2026 18:48:00 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Frank Li <Frank.li@nxp.com>,
	Xu Yang <xu.yang_2@nxp.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	imx@lists.linux.dev,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] perf: imx9_perf: Check ida_alloc() result
Date: Thu, 24 Dec 2026 10:47:50 +0800
Message-ID: <20261224024750.33264-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

ida_alloc() returns a negative errno on failure. ddr_perf_probe()
stores the result directly in pmu->id and keeps initializing the PMU.

If the allocation fails, the driver can create a name such as
"imx9_ddr-12" and try to register a PMU without owning an ID. Check
the allocation result before assigning pmu->id and return the error
immediately, matching the pattern used by the i.MX8 DDR PMU driver.

Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 SoC DDRC PMU driver")
Cc: stable@vger.kernel.org
Reviewed-by: Xu Yang <xu.yang_2@nxp.com>
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance: I found this bug. Codex changed the code; I reviewed the patch.

Changes in v2:
- Add Cc: stable@vger.kernel.org as requested by Xu Yang.
- Add Xu Yang's Reviewed-by tag.
- No code changes.

v1: https://lore.kernel.org/all/20261222082138.2240-1-zhiqizhangg@gmail.com/

 drivers/perf/fsl_imx9_ddr_perf.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/fsl_imx9_ddr_perf.c b/drivers/perf/fsl_imx9_ddr_perf.c
index 739c6567cd..2fc4d35009 100644
--- a/drivers/perf/fsl_imx9_ddr_perf.c
+++ b/drivers/perf/fsl_imx9_ddr_perf.c
@@ -797,7 +797,11 @@ static int ddr_perf_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pmu);
 
-	pmu->id = ida_alloc(&ddr_ida, GFP_KERNEL);
+	ret = ida_alloc(&ddr_ida, GFP_KERNEL);
+	if (ret < 0)
+		return ret;
+
+	pmu->id = ret;
 	name = devm_kasprintf(&pdev->dev, GFP_KERNEL, DDR_PERF_DEV_NAME "%d", pmu->id);
 	if (!name) {
 		ret = -ENOMEM;

