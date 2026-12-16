Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415895;
	b=jFak9iARxYDY01aNgOoWlfhbYnRyQYBLoND/a/1n5zTKq+u3SBvv1KYycs6M+bXFMSRh
	 x6lHxf7nA29MCpzVP0y35U1Mrq/ZgnoFy1Ee9svd3wcsfdz0E4EC9UsEIyw0TkbxPvsW0
	 qRoBpvhF+w+lZxtA6qCAhtnbVH5cZBTo6b5vMrmk+/upqX7k3Ake+Brc/lkuYxYmSO7mH
	 7LUwFKeHFkS5mJOU88QcbUuLbtB/RLSCN0qeMvl1QZZqVQy93O2OQTtxZTSiXZoyGlu4L
	 vKHZ0Zn7fDQYh8r1Cc+6kx5jzxNBYi0KTZpAaRrlP7RvdyAaaZIDkkUH//6+Pgn46Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415895;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=APhrew8gCym7ngKLJYFucWkLC5ePjRjCIf9VY06Kk04=;
	b=fR6Aqh2nTRtkg6GW9HGiWOvp6nkKczxQchWKPKGjc+rk0XEq/5UnMfFawKMkqzT5JOSc
	 qprZtFZDWtlHM27tbqQb+x2P4w1ZEW09kQUEXgC9U/Me6PiGA9eq04oJNJKLhDYPYHQFK
	 Kqv0/xbgebIeYmhYiGZSTPolbfO+kP4GFJJ1SRJ2DGDPCF5VyklrrF1Kp+QSDsMeDjtmO
	 lEiGNpohOE3ObQBAQXIz5zJRhsnXHFc3TPEj4nuwbTf+WQjBc33WbbvltRzLNRHIMfGl+
	 cgofaSK4MVg+bLDaN9M/CWNZzKEgIBbuz2CRVYDXZsLhnLXKCjW2h9GTCMRXFDKSLGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oqFHJULF;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBCA606A322;
	Wed, 16 Dec 2026 10:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBCA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oqFHJULF
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797415889; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=APhrew8gCym7ngKLJYFucWkLC5ePjRjCIf9VY06Kk04=;
	b=oqFHJULF9yYiChQYaFmHNGpe0cNO/I7bAFbOMIZwQrnfSYJUd0h+L1MGcDeexeIf+uryKQeJMG3pOhm7Tf3hZTlcLVnjrX8Bcz9wTeetioqrhY1lHSGWSf7i5g+K7qTv4YeyIvNr0L6/4vWPJTKtHX3d07/qqO0G0qc6iBDqByc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XHY-z-G_1797415879;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHY-z-G_1797415879 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:11:28 +0800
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
Subject: [RFC] perf/arm_cspmu: nvidia: Clarify PCIE-V2 BDF filter lifetime
Date: Wed, 16 Dec 2026 18:11:17 +0800
Message-ID: <20261216101117.3227408-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260324012952.1923296-5-bwicaksono@nvidia.com>
References: <20260324012952.1923296-5-bwicaksono@nvidia.com>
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

Hi Besar,

I have a question about the expected lifetime of an inherited BDF filter
in the PCIE-V2 PMU driver.

On current mainline, pcie_v2_pmu_event_filter() uses the group leader's
filter when a sibling has no explicit config1 filter and the leader has
BDF filtering enabled. Perf promotes each surviving sibling to a
singleton event when the leader is detached, which sets
sibling->group_leader to sibling.

The following sequence looks possible from the code:

1. Open leader L with src_bdf_en=1 and src_bdf=X, and sibling S in the
   same group without a source filter.
2. Start both events. S inherits BDF X from L.
3. Close L while S remains open and active. perf_group_detach() promotes
   S and sets S->group_leader to S.
4. pcie_v2_pmu_event_filter(S) now returns the default root-port filter,
   although S->attr.config1 has not changed. A later schedule-out/in can
   program this different filter.

Until that rescheduling, validation can also observe a value different
from the filter still programmed in hardware.

Is falling back to all root ports intentional when a sibling becomes a
singleton, or should S retain the BDF it inherited from L?

If retaining the inherited BDF is intended, at which point should its
value be captured: when S is initialized, or when it is first
successfully scheduled?

This is based on source inspection and a small state model; I have not
reproduced the sequence on target hardware.

Qoder, an AI coding assistant, helped inspect the perf group lifetime and
prepare this question. I reviewed the analysis and the validation limit
above.

Link: https://lore.kernel.org/all/20260324012952.1923296-5-bwicaksono@nvidia.com

Thanks,
Jiangtian
