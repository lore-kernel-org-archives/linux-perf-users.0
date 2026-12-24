Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097728;
	b=hASJCQ/uUUW47Al6GrJa6+/nXC5Mhk+NDTAL6iaAk6q6uHH2MkMYpeYxNyMrks6LqOZC
	 X6o5mv4m8vmiS1YCyspU2aGRYsQygb8++f03UnK333bUI3dWBAv5FRN5Etnhb5q7gnoLr
	 jH2o4pa7WXIQLM8nENyhazQM1pg6/Xl3kc57+P1juXOlJ7nxXkhDMx95tK4TtNy61fWoL
	 1Aal9b5dwKrfaYvNiTOCRKjUlXY5WuGGWfNHp5SWFpEzfEBYlkbLjqyrIrIXvfDhV90ia
	 YZZxhN4fLIrTQgZ0ybu9ft9kTP7OthdI9kvZ3eoWDbAhAZyKSWIp0YReFrMLeakdQBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097728;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jf7iL+VALzuTTidW5NaSk1shtPyQRQwr38aT/lnbRFk=;
	b=VltibQE0iH2zok++sxQvdp+HEM8lrjQgPtFPzO4/gG5Y0OGaEo/xKxTNdlt3F7dc3kNt
	 YrRFAMS7AxbaUbki90mB5KPErhdrG4HWbN3juPyz/H7YoNeVZfXP+Z41ys3cwhDgfqNoK
	 EDM3wDFqwOK+Wdy1sDLrNVsP948c6C2xLFJvDyC671UGl3JwjL/IuTeVRNOJOzmKYBQU9
	 shjL3Q+eIuyJLRVExIdE435l+T/UIOK9ZFzg4Ezt1jS0G0xyb/Ff2wCxAlwP1WT0M1oZn
	 0IkT1Sjbq0IN9Z5Ry4XytWArGBrmkBkH2isSufCnsow8tIxK84JpW8oWgEkWEPY545Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uy1kr4yx;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F3D606A320;
	Thu, 24 Dec 2026 07:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F3D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uy1kr4yx
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798097724; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Jf7iL+VALzuTTidW5NaSk1shtPyQRQwr38aT/lnbRFk=;
	b=uy1kr4yxLAbVdoPvLU3WedBqEePdNNovSYkfic2sPYIcztL+N6l69tzwXMCPAHkUwsm3t93itvkTQoBJ3k/pZUj4Kq+6unYaqxCWQb8WYPgRHvSG7akM2PbUdTSN54kKYcu7x18GZm0mGaYvILqRvjYWk2c1l2c4NkLmeT00u3w=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XIPoW8s_1798097723;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIPoW8s_1798097723 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 15:35:23 +0800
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
Subject: [PATCH v2 2/2] perf: nvidia_t410_c2c: fix cpuhp state leak on init failure
Date: Thu, 24 Dec 2026 15:35:06 +0800
Message-ID: <20261224073506.2881836-3-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224073506.2881836-1-jiangtianfeng@linux.alibaba.com>
References: <ah2gKxlr8mBSSg9f@willie-the-truck>
 <20261224073506.2881836-1-jiangtianfeng@linux.alibaba.com>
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

From: Saurav Sachidanand <sauravsc@amazon.com>

If platform_driver_register() fails, the cpuhp multi-state registered
by cpuhp_setup_state_multi() is never cleaned up. Add
cpuhp_remove_multi_state() on the error path, mirroring the cleanup
in nv_c2c_pmu_exit().

Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")
Reviewed-by: Besar Wicaksono <bwicaksono@nvidia.com>
Link: https://lore.kernel.org/all/20260514010629.76558-3-sauravsc@amazon.com/
Signed-off-by: Saurav Sachidanand <sauravsc@amazon.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/nvidia_t410_c2c_pmu.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t410_c2c_pmu.c
index 8130dac67154..8939daad5c51 100644
--- a/drivers/perf/nvidia_t410_c2c_pmu.c
+++ b/drivers/perf/nvidia_t410_c2c_pmu.c
@@ -1034,7 +1034,12 @@ static int __init nv_c2c_pmu_init(void)
 		return ret;
 
 	nv_c2c_pmu_cpuhp_state = ret;
-	return platform_driver_register(&nv_c2c_pmu_driver);
+
+	ret = platform_driver_register(&nv_c2c_pmu_driver);
+	if (ret)
+		cpuhp_remove_multi_state(nv_c2c_pmu_cpuhp_state);
+
+	return ret;
 }
 
 static void __exit nv_c2c_pmu_exit(void)
-- 
2.47.3

