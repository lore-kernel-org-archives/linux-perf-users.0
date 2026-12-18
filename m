Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574115;
	b=mKYmTHh9alKzdEK7/VYjkr5HHlg2bABqbpEhUkB5VrMn1i1CziqQhk41f247WUxGvkfQ
	 T8q1TPemuyXiKTEk269+Q7obIj8/KL7+qkiVxPZUcT3kmiW4EbVkhHVt7N2M3Yg6BjIZm
	 bBtpdY8SvbedsUrmENn7yztVjbCjz6C8RvsbPyxAvdKb4ufQPQ2RK5MB8u68l+2JaOMJz
	 t+4di64fzDCR6kNB9/uIgkeq5zlPGxkx+J6i5PVwjgwpDnhVHIkvA63vDQbYueHeJpkft
	 ups8H4WI3YP4grkwhvEFKTO9JRXunM66O9wTUgHJxk61cTMf5x/7YMxq5dZ7HB4CfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574115;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UWBuDobAve/+stftr2g6eyck5z5M5n3HEkgXTxzUBSE=;
	b=wgz0TtOdxQh7Jh6m7pG2FYv6/62BTuK2UGkx1aA9/X+UFU1KJMlDh1AOhG8E344bswbz
	 mbkbUAROmXu8I7rqB3GaZ8pZRLlnOtm6lFLsuZ1nBvUfDd4fbZ+u6SjLsk94Li4/mVCSF
	 TChdUwS0myVDVCMtROzUMqO680FtCIHSwhi8CBcWpPU6Nj1QT7R5uTN0Nmk4X40qF6O5v
	 JjarcXk7UN2fNROI7ZuNVIBxFAJlu07QRqauoSdvuS5s5HWKZOeV+Cb9Tyb3OmWkcwMDI
	 gewipq78ms5nMLKYbf+1BQSkBxc5+Y8Oecu4YLII5pPuXv3IW7UlrPwAuCEozNKDihQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jcqhOdhC;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35859606A33C;
	Fri, 18 Dec 2026 06:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35859606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jcqhOdhC
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797574111; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UWBuDobAve/+stftr2g6eyck5z5M5n3HEkgXTxzUBSE=;
	b=jcqhOdhCtEWBrSKq5vOl9BpyZEO498NCJ2edFULHdQMjzr0PlVCIdZOekJ3uW+AUI+MagczvmTASo3EP/roSf15EuiIBfYTLZ2cSy0uWiyuN7SaMc7ZAyQNmGOVSGddSjFTco8ZLnlA3NfEUPfnKng60jMN/7riiHIk1GoyeHw4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XHdX6Ch_1797574109;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdX6Ch_1797574109 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 14:08:31 +0800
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
Subject: [PATCH v2] perf/arm_cspmu: nvidia: Fix TGT address mask example
Date: Fri, 18 Dec 2026 14:08:26 +0800
Message-ID: <20261218060826.419290-1-jiangtianfeng@linux.alibaba.com>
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
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
v2: Add the missing Signed-off-by; no code changes.
v1: https://lore.kernel.org/all/20261218054404.387317-1-jiangtianfeng@linux.alibaba.com/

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

base-commit: d0d767939b4e8d581e6f4947b8b223282b99b8b1
-- 
2.47.3

