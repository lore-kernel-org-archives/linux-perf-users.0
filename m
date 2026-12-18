Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572607;
	b=cTlSx7X2vUfcLGcV6bRy77wqR/pC2qZ+J9VRX0vtjgxTYJCpW8nCajUkbWk4ucNVM1+9
	 5U01BswSybOQS5COFaWTjrYVwmgOSdsy+RGr2XJ2RWurZOZvv8wH3noQ9xI8Fk8k0rV36
	 zIHiafSlpQtia3/BmIoGU1JrMRNF0ZgMYYMxjdBNoxl3SP2fEw3A/UD6HsZSbwMSs/H3+
	 p74eis9sh4xkqlWkkeAaKJRU2G3BaAn3ieUq5rvKItufzDYdMsvdshfdE5nB0FpqkavTS
	 Ljy084ikmUAjY0rY9zg8hliy/WTFtfBHqzZFNgy+nh9CyAR/rjNfd8qdVXtr0yYv9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572607;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eg4OU9aJ0e9Ewbe8+XzLkptoQSt+ML+fsK9XW75p/NY=;
	b=aITKJwRQukFY4uB5Xyao0M+F1tXySWElMbEEx9OTLMuD/s/rKGhWReLbv/UlNLfUmsNE
	 649e3HaqSQbP4U9WbghU6YGmqJvqZgjzAlRjSTJRttQhUAahYSX5ypIVLVbnhW55pym0G
	 4jCzMha0bzqJQSa/89OX+gYGTK+lSb/d3t75tXK4lK20DS4PzRunGCavfbK8FeMcH5x19
	 bTV9a8ZQao+VA0+wmYUQHr/AISlGdXtKqL0M/WmfhINggpwJGfzG7Sy8H1yqW1SWmUM6U
	 AXd2LhDXOLH1BU+THcrTX1wsAUAVbdYSXIvmhllUGz2WMj1KNUIlgtNEROg0UpXX8AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ANjvYwN8;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7E8606A32C;
	Fri, 18 Dec 2026 05:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7E8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ANjvYwN8
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797572603; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=eg4OU9aJ0e9Ewbe8+XzLkptoQSt+ML+fsK9XW75p/NY=;
	b=ANjvYwN8b2aXL/0qL+A6zgXd1rY6ULMIXL1spa+7jtnZSsjYMOuQ1sINkGskpLQb/2xKy1wa3kmCVef8sZLWNLyksXrmIUmR3WXLM07Kx0iCz824SAzzmEZmYmHkMt6zaGUk0OHj3ef9BBAoMMhxJ7Qc+xZtiaSix8p8DS+sfZs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHdTMNy_1797572593;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdTMNy_1797572593 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 13:43:23 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf/arm_cspmu: nvidia: Use UCF cycle filter defaults
Date: Fri, 18 Dec 2026 13:43:12 +0800
Message-ID: <20261218054312.386643-1-jiangtianfeng@linux.alibaba.com>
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

Programmable UCF counters use ucf_pmu_event_filter(), which independently
selects all sources when no source is selected and all destinations when no
destination is selected. Cycle events instead use the generic filter
helper, leaving the unspecified class at zero for source-only or
destination-only filters.

Register a UCF-specific set_cc_filter callback that reuses
ucf_pmu_event_filter(), so cycle and programmable events apply the same
independent defaults. Other PMU implementations and the shared callback ABI
are unchanged.

Qoder, an AI coding assistant, helped analyze the filter mismatch, develop
the fix and source-derived checks, and draft this description. The model
and build checks are not runtime or hardware validation.

Fixes: f5caf26fd6c7 ("perf/arm_cspmu: nvidia: Add Tegra410 UCF PMU")
---
base-commit: d0d767939b4e8d581e6f4947b8b223282b99b8b1
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index af256f662731..d5883b0837cd 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -420,6 +420,14 @@ static u32 ucf_pmu_event_filter(const struct perf_event *event)
 	return ret;
 }
 
+static void ucf_pmu_set_cc_filter(struct arm_cspmu *cspmu,
+				  const struct perf_event *event)
+{
+	u32 filter = ucf_pmu_event_filter(event);
+
+	writel(filter, cspmu->base0 + PMCCFILTR);
+}
+
 static u32 pcie_v2_pmu_bdf_val_en(u32 filter)
 {
 	const u32 bdf_en = FIELD_GET(NV_PCIE_V2_FILTER_BDF_EN, filter);
@@ -894,6 +902,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.filter2_default_val = 0x0,
 		.get_filter = ucf_pmu_event_filter,
 	  },
+	  .ops = { .set_cc_filter = ucf_pmu_set_cc_filter },
 	},
 	{
 	  .prodid = 0x10301000,
