Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301646;
	b=t6M6bDLhtiyhaJerujsowhP0I0CatqJ14AN+1YkA5OW8gk0L85b/jEs4yq2+0kiXyqT5
	 DHgUGZjTGlvIbuQ4adOb2z6yMxO9xbxdmAaxS8bnA2bay7NfKXls/fz4KKQftFw7jnHKT
	 MiCgIFy2Lpl78fzF+0SKOHhGg6N4YQEoLSsjOW4EXoJqw84365RJ4kXj1gdt+90EBgK2k
	 t5u1W7cAuNqXaFE7Kk6iqXXw05ZHV4I/08od4QXlf8fF82hc/HwPhLcNkilMBQomqoHEk
	 7FkHRw6taGZ78gdNyZBW9OShXzzIvzUr+xMerQHfhRx752N9LsnMeacKCFOnzy552uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301646;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0pgteFLJ48P0Xtys4NXVPDZXvM97GMOs3OEm+YxpOnM=;
	b=VKf5EidW4Olw3KpPZNiq3mGojlSiIm7dktWKN+XSxYmnEaHEKzabKQ8EA9neuQE19dzP
	 yZNnSQd5xMKCweBWst27MXoVyDxths4au4OSqJzeoIituzdXnNJdgPQ1Iy040Nfm9FeGa
	 W1CjW1BE8t+HD4TefugmaXl6HwOXh69CD6PQlgTpak7f8oODSzkAk16rkQrGeoIby+frD
	 me4shbmmEy5nfSMqzWt7P2D0g1PX90PcqTqc2/TcsZPMQsMV8sMBNqEqS62LXXx45eydt
	 PMrlZvyAu70gYZBBelWWuvRVeui6zP/60zLxDZMCCiyNTEvo7DfKkqSIfd/JXti3B/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uBUavwtx;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5BF606A681;
	Tue, 15 Dec 2026 02:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5BF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uBUavwtx
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797301631; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0pgteFLJ48P0Xtys4NXVPDZXvM97GMOs3OEm+YxpOnM=;
	b=uBUavwtxFO0jmE0CX2vJdfvbgDPaI0HqNfmVBmtylVob+9x6wT72K7XZSczy6grHPr2HDG7R7ptSh9nn7lmVRC+lWnvKH7Xtk9eLxgAX4JvGwCIAbx+ydVEo/p8SFvL6mYf1AoX7/LSc6EaxtBQJ3quTOZTE2bA8T2aLbidsL70=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R331e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XHMJIT7_1797301621;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHMJIT7_1797301621 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 10:27:10 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: bwicaksono@nvidia.com,
	will@kernel.org,
	mark.rutland@arm.com
Cc: ilkka@os.amperecomputing.com,
	jonathan.cameron@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] perf: nvidia: Fix C2C OUT_STATUS register offset
Date: Tue, 15 Dec 2026 10:26:58 +0800
Message-ID: <20261215022658.3011165-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <MW4PR12MB67772B1F1F463C4FD5EA83EAA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
References: <MW4PR12MB67772B1F1F463C4FD5EA83EAA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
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

C2C_IN_WR_REQ_CNTR is a 64-bit counter whose low and high halves are at
0x88c and 0x890. The current OUT_STATUS offset aliases the counter high
half, so status reads return counter data instead of the output status.

Set C2C_OUT_STATUS to its actual 0x894 offset. Leave the IN_WR_REQ
counter layout and 64-bit hi-lo-hi reads unchanged.

Qoder, an AI coding assistant, identified the register overlap and helped
prepare and validate the fix. Besar Wicaksono confirmed the register layout
and the original offset mistake.

Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")

Link: https://lore.kernel.org/MW4PR12MB67772B1F1F463C4FD5EA83EAA0502@MW4PR12MB6777.namprd12.prod.outlook.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/nvidia_t410_c2c_pmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t410_c2c_pmu.c
index 1fc2adeb7195..8130dac67154 100644
--- a/drivers/perf/nvidia_t410_c2c_pmu.c
+++ b/drivers/perf/nvidia_t410_c2c_pmu.c
@@ -48,7 +48,7 @@
 #define C2C_IN_RD_REQ_CNTR          0x87c
 #define C2C_IN_WR_CUM_OUTS_CNTR     0x884
 #define C2C_IN_WR_REQ_CNTR          0x88c
-#define C2C_OUT_STATUS              0x890
+#define C2C_OUT_STATUS              0x894
 #define C2C_OUT_RD_CUM_OUTS_CNTR    0x898
 #define C2C_OUT_RD_REQ_CNTR         0x8a0
 #define C2C_OUT_WR_CUM_OUTS_CNTR    0x8a8

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
-- 
2.47.3

