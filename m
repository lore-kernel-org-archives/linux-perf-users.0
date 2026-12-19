Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672158;
	b=sizO4w5RQpuPuroT6ifKPx2iCMUyofwaZwmShmVfrcw/QCvhA1f4LAtYMMTzPskNEWz4
	 LQKE5dF4Hy9mxvF7J5iHv5dBA5Ey1g232DQMpbxgLkx4WZ6O172oMREMYyVZ7SzSJvt2j
	 eWjw8mXH7AxHEXwI7U0ztEI+juAlHAmWFMtBCObXjm5XiSjLF6TwM469odtV1GLN7bu3A
	 wDEbDsmiPAnB5AKlsZuBtI2ozbYvGEvABmxGNnOr2UPCc+NMpCcE7e+XY8vAvl6k0sp6V
	 gPZDMRrdWB6noo8euIU1xC91iXs8Y8pxXhTUd96JVWXLFf4J5nqCz1Z+b+lfxtELfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672158;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YLh7Wu0ZbaW/xkkQbbCTtrj/vlrLopJ9BV8mUjimyMI=;
	b=wwEcQk4tm0YhsyTvHq3+9I9e06h9XtfKEybTOFEAz1ohyLo+U5kUtT3woK0xybSrBlNm
	 FMJH3rWQf6zJgjqQqoGivLkh/YjfY8G/h4rTiopPrMZNCMiqXGL9XhiALtAQLbw8ew5M4
	 IaR7O3swrpaiyyaaLVAhdQRQk5cmaYlf/ZyAcWk9pXPiD65+7l08w3SDNtw3Y2WiAsjxl
	 HeqNQXiWYSCYNWNd6h8N1kthAVsgQK07tF4lt3xo+bH8vqcRwh7fbkxnWjoj6HNaREkcA
	 NZwRwC+5461fFbjTsVI6q7rIYzcaeH/z+d53J2ivd0G4cVZpKgyI3ci00P6/sGb/eiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YhmumcXP;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAED606A32F;
	Sat, 19 Dec 2026 09:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YhmumcXP
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=YLh7Wu0ZbaW/xkkQbbCTtrj/vlrLopJ9BV8mUjimyMI=;
	b=YhmumcXPZ93q05zxvcZL71LB36Fhvam5DbIwqIO0lMTZXUIw6XXfFYqfNiW/h3HkshPOwUcNz
	Vliy8nUsRFSBSy0npoHti7YXaCYYVbJDfUUGv6uKjBPzLMEIbb8PzDyoIjJOJ9KN4S9rCIy0YqW
	K+U72sZ/5EzAZnlek79rZ8Q=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jrzXS3MgKz12LFQ;
	Sat, 19 Dec 2026 17:20:56 +0800 (CST)
Received: from dggpemr100011.china.huawei.com (unknown [7.185.36.127])
	by mail.maildlp.com (Postfix) with ESMTPS id 443F340579;
	Sat, 19 Dec 2026 17:22:32 +0800 (CST)
Received: from kwepemq100009.china.huawei.com (7.202.195.112) by
 dggpemr100011.china.huawei.com (7.185.36.127) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 17:22:32 +0800
Received: from huawei.com (10.50.163.32) by kwepemq100009.china.huawei.com
 (7.202.195.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 19 Dec
 2026 17:22:31 +0800
From: Junjun Mo <mojunjun4@huawei.com>
To: <myungjoo.ham@samsung.com>, <kyungmin.park@samsung.com>,
	<cw00.choi@samsung.com>, <wangyushan12@huawei.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <linux-kernel@vger.kernel.org>,
	<linux-pm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-perf-users@vger.kernel.org>
CC: <linuxarm@huawei.com>, <zhanjie9@hisilicon.com>,
	<prime.zeng@hisilicon.com>, <wanghuiqiang@huawei.com>, <xuwei5@huawei.com>,
	<zhangpengjie2@huawei.com>, <mojunjun4@huawei.com>
Subject: [PATCH 0/2] devfreq: hisi: Add uncore frequency scaling via L3C PMU events
Date: Sat, 19 Dec 2026 17:22:28 +0800
Message-ID: <20261219092230.1730096-1-mojunjun4@huawei.com>
X-Mailer: git-send-email 2.33.0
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemq100009.china.huawei.com (7.202.195.112)

This series lets the HiSilicon uncore frequency scaling driver estimate
uncore utilization from L3C PMU events, in addition to the PCC feedback
it already consumes.

Patch 1 exposes the perf type of a registered HiSilicon uncore PMU to
in-kernel users. The devfreq driver needs that type to create in-kernel
perf events for the L3C PMU backing its frequency domain, since the type
of a dynamic PMU is only known after perf_pmu_register().

Patch 2 registers a devfreq-event device backed by those perf events and
reports the highest busy/total ratio across the L3C PMUs in the domain.
The event layout is selected per HID: HISI0214 (v2) exposes a busy event,
HISI0215 (v3) an idle event normalised to busy at read time.

Junjun Mo adapted this series to the mainline 7.4 tree, including the perf
namespace export, ACPI device lookup and Kconfig dependency updates. The
series was build-tested for arm64 and validated on Kunpeng hardware with
functional and specpower tests.

Jie Zhan (2):
  drivers/perf: hisi: Allow in-kernel users to look up the L3C PMU type
  devfreq: hisi: Add devfreq-event support via L3C PMU

 MAINTAINERS                                  |   1 +
 drivers/devfreq/Kconfig                      |   5 +-
 drivers/devfreq/hisi_uncore_freq.c           | 472 ++++++++++++++++++-
 drivers/perf/hisilicon/hisi_uncore_l3c_pmu.c |   6 +-
 drivers/perf/hisilicon/hisi_uncore_pmu.c     |  58 +++
 drivers/perf/hisilicon/hisi_uncore_pmu.h     |   5 +
 include/linux/perf/hisi_pmu.h                |  24 +
 7 files changed, 562 insertions(+), 9 deletions(-)
 create mode 100644 include/linux/perf/hisi_pmu.h


base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.33.0

