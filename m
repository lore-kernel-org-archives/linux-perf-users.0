Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572660;
	b=3YSl57WVYqHzxsL9F0K3G7Z2FqclJNDzKzYNr7qKS5xvk4gIhaWR6OWyrCXbRjNsysDu
	 Rv5VKIj7ZvLHboKgo65itpdQe+HRvnObGWoev9V/ct2KBDnHLVYOLmZ+F5x7seiAN/B0z
	 Vd6mXQauYjyMQSS6h7hcIdm/bkYbsrYLkbVPPecBrY7huICD4ldBs0tfagL+Gfm49f3sM
	 pWI8jVuK8EgVtHI1d0yCKC4Gf3BlaAeegnsfYvt6lyx1WyxdvRuCMpQA80Ke4Pxd1dKAR
	 T7oSsyFlOKKrDfKMRh+tuXXFxYPlz61/E0QaZdpkGgjrjfPbyKd+y0IN8wpA5T4zsbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572660;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5X7QmlcCasNl+GrAhRC/WOR0LnXmGs8C4LipS0mStys=;
	b=01QF5uVr3rARtNGQNAG7JYl8nCQBE75cIHDcKQnLOPqN9tK4Opx9xZZ/1Dlw+1klwhYO
	 V4hBeAmhsitrqi2wfih6PWbqOmsvszB/pbCTn52orua5U0YRfJeKYc8pK7/l1L7sdZwxN
	 bVaJlTa5LrQmJx09KWA3nYtFp+7RwuzzZBL++txvRuBppdsmE7lyI83caDWllDBMUa/X+
	 L8qsS1vrItg/qlYw3fBiCyrmpewvbXMpbmBWJG9D6Gjw1Vjt2+KYgLgywJTO1sMx3fhZu
	 GBxZIglspJTdekIul7kVpc4IYfZr1fqdC29YnrRYrH6kmzLm1ifkIxArmWtscadHelQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sYCMWg9R;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6304A606A31D;
	Fri, 18 Dec 2026 05:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6304A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sYCMWg9R
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797572656; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=5X7QmlcCasNl+GrAhRC/WOR0LnXmGs8C4LipS0mStys=;
	b=sYCMWg9ReoMhMOwBZey2jN0dswuE8YldTZ2bgusL0S7yyVFwxKAg5+tsriI3SbcRcG48/Iyhe255srzZhi4kmWDblHeCltrYdiqoctHWZWVPYHdQrEDzECdYcoNxEZyA3a/V3++IjO60SEmARGiveodGKbEgjK9mrBs8A0BSr2s=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XHdVuMy_1797572646;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdVuMy_1797572646 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 13:44:15 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Jon Hunter <jonathanh@nvidia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: [PATCH] perf/arm_cspmu: nvidia: Fix TGT address mask example
Date: Fri, 18 Dec 2026 13:44:04 +0800
Message-ID: <20261218054404.387317-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

The TGT example uses base 0x10000 and mask 0xfff00 to describe the range
0x10000 through 0x100ff. With the documented comparison

  (addr & mask) == (base & mask)

the old mask compares only address bits 8-19 and ignores all other bits,
so 0x110000 matches too.

The base and mask formats are config1:0-63 and config2:0-63, and the
driver programs both as 64-bit values. Use 0xffffffffffffff00 to compare
every address bit above the low eight bits, without high-address aliases.

Qoder, an AI coding assistant, helped check the arithmetic and draft this
documentation correction. Arithmetic checks are not hardware validation.

Fixes: 3dd73022306b ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE-TGT PMU")
---
base-commit: d0d767939b4e8d581e6f4947b8b223282b99b8b1
Validation: five address/mask arithmetic checks passed; the old mask
reproduces the 0x110000 alias and the new mask rejects it. No hardware
validation was performed.
 Documentation/admin-guide/perf/nvidia-tegra410-pmu.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/perf/nvidia-tegra410-pmu.rst b/Documentation/admin-guide/perf/nvidia-tegra410-pmu.rst
index 0656223b61d4..a1387bf5e999 100644
--- a/Documentation/admin-guide/perf/nvidia-tegra410-pmu.rst
+++ b/Documentation/admin-guide/perf/nvidia-tegra410-pmu.rst
@@ -347,7 +347,7 @@ Example usage:
 * Count event id 0x1 for accesses to PCIE BAR or CXL HDM address range
   0x10000 to 0x100FF on socket 0's PCIE RC-1::
 
-    perf stat -a -e nvidia_pcie_tgt_pmu_0_rc_1/event=0x1,dst_addr_base=0x10000,dst_addr_mask=0xFFF00,dst_addr_en=0x1/
+    perf stat -a -e nvidia_pcie_tgt_pmu_0_rc_1/event=0x1,dst_addr_base=0x10000,dst_addr_mask=0xFFFFFFFFFFFFFF00,dst_addr_en=0x1/
 
 CPU Memory (CMEM) Latency PMU
 -----------------------------
