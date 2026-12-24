Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097728;
	b=EKth4FGIhRadVEkZBoylYSZlB4TS5v+0Yu7CKOnDHQddmIA9cTfCrnkLvOr/eJuevX5v
	 MCIbI2B26UqOlZVYn2c7J3bhEK60DZzq++2CfLvg/ssalZn1OcncORffu5mYjUEkKhlC+
	 qx3P/3pTl4w9palklNo2liKubDfrjdf2t9YHub8FGLrMAMen2bLczPhAi5KQvAH7zSE2X
	 WNIFlNn1iA4eU18RVU5ls77xDg10IRJzE6GKm0N+Su4hnhuAiGTPQdyoK9jVOCiOZ2YOG
	 U5LAX84y7HzHOZIIBZP2I/B39mFsqE/ikKn+fmm3etKbap/CYr0/PXQHTSUPMNOXyKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097728;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dGgWz782RG6fsyNPCsaGZ9bdsrEsb2qnZqg23NfcVNA=;
	b=cqL8vTVnEBG51y2dGL+MbyiGT9iZ8M5sb381ZgO6gIqvBwfIN1i+sffEiHRc2z9UaKrz
	 40+mjG7Z2EzQ7DXyOtUvR1R0Cha+ocRo+v/SrOSIxm1HCIEyMivZSMg8Vj4CahLmKgZAA
	 CKRPRgc4Y4crfsE8z0HpgtQNgvgW6WxgS0/BZmslKzuy1nG3Uo//zaeWzohJld28z33pJ
	 2nFdr8nYXPNZW4DsSHWil5Tv61csoRBCpMsjBnPZEBmNdmwKircfic265PPeEuycuddEn
	 h4XkglQM1Mnm37/tIVRmd8vdg5abTZUsfsWbkbuBYIgIqFcPToGlXP0gUzmZoCHVAYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MI08M4GT;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B806606A31F;
	Thu, 24 Dec 2026 07:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B806606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MI08M4GT
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798097723; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dGgWz782RG6fsyNPCsaGZ9bdsrEsb2qnZqg23NfcVNA=;
	b=MI08M4GTGLsh+CHXJsuj5cvyKJp+ApSo3BgX/Chr2yxiDg+K/wJPo+NOWHgxk3PKRWCS3OOp7V/i1UDdp++EAqrnXOVSKe98jEITqbl1JbzXJH0UwUOvZeDxoWD+O+8m3CR+BQuUOs7V0AO/J43m+I2mJ93Tla8r2af+DolHlfI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XIPoW1Y_1798097706;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIPoW1Y_1798097706 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 15:35:22 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Saurav Sachidanand <sauravsc@amazon.com>,
	aghayev@amazon.com,
	juew@amazon.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2 0/2] perf: nvidia: fix Tegra410 cpuhp init error cleanup
Date: Thu, 24 Dec 2026 15:35:04 +0800
Message-ID: <20261224073506.2881836-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ah2gKxlr8mBSSg9f@willie-the-truck>
References: <ah2gKxlr8mBSSg9f@willie-the-truck>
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

Will asked on the original thread for a respin taking Besar's and
Sashiko's comments into account, including a cover letter.

This reduced v2 series keeps only the cpuhp multi-state cleanup on
platform_driver_register() failure (originally patches 1/4 and 3/4, with
unchanged code) and drops the old patches 2/4 and 4/4. Besar noted that
the extra counter update in stop is redundant with the pmu_disable
callback, and Sashiko also flagged counter/lifecycle problems with the
stop changes.

Saurav's authorship, original Signed-off-by tags and Besar's Reviewed-by
tags from the v1 replies are preserved. Qoder, an AI coding assistant,
helped prepare the reduced series and run validation.

Validation: W=1 builds of both driver objects and full ARM64 Image/modules
build pass on current mainline. Direct production init/exit KUnit in QEMU
with injected platform_driver_register() failure passes 3/3 for each
driver here; on pre-fix code it fails register_failure_unwinds_cpuhp_state
in both suites and passes the other two. Real hardware NOT_RUN.

v2:
- Keep only old 1/4 and 3/4 (CMEM and C2C cpuhp init cleanup),
  unchanged code.
- Drop old 2/4 and 4/4 (PERF_EF_UPDATE in stop) per Besar's review.
- Add cover letter, carry Besar's Reviewed-by tags and link v1 threads.

Link: https://lore.kernel.org/all/20260514010629.76558-1-sauravsc@amazon.com/
Link: https://lore.kernel.org/all/ah2gKxlr8mBSSg9f@willie-the-truck/

---
 drivers/perf/nvidia_t410_cmem_latency_pmu.c |    6 +++++-
 drivers/perf/nvidia_t410_c2c_pmu.c          |    7 ++++++-
 2 files changed, 11 insertions(+), 2 deletions(-)

