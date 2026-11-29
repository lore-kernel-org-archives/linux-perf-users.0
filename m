Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917115;
	b=vy3Uq+mO476yDfsJxxb3A6dP7s7SBWD53FjKGM7H3NcOHO9nYtWRClZ46d2IejUpdUsj
	 hJqOCFQbdpuNmn9Qe3xKOBWgJ0paRiyIFGZJP4/qQnLKpqOPFDNIjR9JxPtVKgbyVo07A
	 8qn2g14pBHJ2/kjGM9UOJpoPk8tBTQ/lGlmEGl+tCcoRISsOedNP4RT0QYotwjgmjPcjN
	 BChN0wMdSXdPvGrdgZNdMnwiRETxiy8wjh55+/G+NDSEmlpVSLNhZfd7Ts9Jl2N0pw1wK
	 akBkVwPOuth/wKMRrux/6jdl8lAMCgv/9Py8cuZzLtF1rHUrEbcfxRzXwJQDDVFL9HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917115;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hCn0ZPjt95IG9upxWXIupZVsP6iKtcLhxAEwmfF79S4=;
	b=pxruCglus5bHtWAj2WznF4EpGKxgw1ztWrQZrGZ97PqlRuSQpyK6oqtJ93DasZ1ktZi1
	 KbX5dTqpOawqR2+1k3ZLzL9hec0AuoPbP1VfQX1ooPe7sVJcouY3GVSNXgr+Kw/1uMJV5
	 vn47uyGbCNSDh4p+WztlR+PmJ3r2r9ZnPSrhpkbuKWfS60gXNqXFUyMXuruw744zeDvoO
	 VnQpvl2GIsiLB0sMIoK7Kht4vTfEfz0V7bu5csQTnF232nnRMsojjvJF5ySNrqv5Rl9Ua
	 o7HcVjQRfryJBVpOfJ+HWblNWmKBfvar9eAXnwTORpRq54I6NX4/zLbse/Ueb2LjGdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="Oslaod/a";
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79002606A31C;
	Sun, 29 Nov 2026 01:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79002606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Oslaod/a
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1795917110; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=hCn0ZPjt95IG9upxWXIupZVsP6iKtcLhxAEwmfF79S4=;
	b=Oslaod/a3ZExYKUk4wU+c2cCMruN0UAzrMFcLUr7Yc1ioxZnaYqbhtHAilLGFieXfkKiN18g2gqDsIHgeF/E0MYW2n5w9ZJqQ6qmBIN7IEN3e3kl4yDeLc6zKo0vgqAMklXqn2rq9qIIqzgkH9vLNHFCN9cyeMe7Wbhf8h062UY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XFbT1h8_1795917101;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XFbT1h8_1795917101 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 29 Nov 2026 09:51:50 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Besar Wicaksono <bwicaksono@nvidia.com>
Cc: Saurav Sachidanand <sauravsc@amazon.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH] perf: tegra410: Fix CMEM PMU init error cleanup
Date: Sun, 29 Nov 2026 09:51:36 +0800
Message-ID: <20261129015141.2779824-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128132334.2245174-1-jiangtianfeng@linux.alibaba.com>
References: <20261128132334.2245174-1-jiangtianfeng@linux.alibaba.com>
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

Hi,

After posting, I found Saurav's earlier series:
https://lore.kernel.org/all/20260514010629.76558-1-sauravsc@amazon.com/T/

Patch 1/4 has the same CMEM init cleanup and already has Besar's
Reviewed-by. Will requested a respin with a cover letter on 2026-06-01:
https://lore.kernel.org/all/ah2gKxlr8mBSSg9f@willie-the-truck/

I missed that discussion before posting. This patch duplicates the
earlier work. Please use the original thread for further review; I will
coordinate any follow-up there rather than send a competing revision.

Best regards,
Jiangtian
