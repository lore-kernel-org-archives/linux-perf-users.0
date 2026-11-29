Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795922057;
	b=cQN1Tx5BjPqdOE0Ro17UcrnDA2iQuzf97Tl1Dq9tFSH1qPZDPvtrX+sZDdy1cVlsWo4L
	 WDkzQwOB92UipzEIz6RZ3sJ3//+e1UMpIDeynrxb7poKZIY4/5RHDCeT/v4TMW3AaO5ic
	 jwyHrTrlnXBIiWMsgaSWm1ykf9LDPKj65zvfQ7HzeQcJCIielUlJJQcDGk5qUT9HdHTe9
	 8UZ1qQ8Xdd41c54YKvb/hdAGk7UkFyxBFAgz9NhAy0X6759pkBQmEE7cWEA8iMJAxHkdy
	 XLnPi3GG58oxWv5uEab7x+sRfi69XF4k6cs0UM7gLVHyE6mG/ElS0dQHkpRyDOv/nnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922057;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LFBuq8wWh6PSyGDsDeL0z3l9qn7rC7MR3DV84wzwK2Y=;
	b=lVTpCbahENr4097KzelkWDssLPNoouvci+RxgLr6mkYxi4o9fuPWBsKLko2ScGLAkb3/
	 mQ1+EbM6xVhu5iXeWj642PGnk78M0szUUE+106pUB0mgjDu7+F/GKdJrflilOzD9ho147
	 v2cZLPpU4CrbaD//KTCPPepn/ExzOwIU5ZranJ0m9fh8uNK+01B+7vqRlLJMJ7IuzPIEU
	 Q1Wsmq5K/yUwjavtQqZuUjulUGtITwbOrAnOsMpPIDX6yH6I+De7BXoYjWiQfL4sMWnxk
	 rAwTJdC1b2M2B0PysUmSF9+sRYOopyP0CkiTOOL820NyShpSydabmkSE3Q5G1GbCqhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XsIUlHEd;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CB9606A31C;
	Sun, 29 Nov 2026 03:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88CB9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XsIUlHEd
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1795922046; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=LFBuq8wWh6PSyGDsDeL0z3l9qn7rC7MR3DV84wzwK2Y=;
	b=XsIUlHEdAL+lF1LyqUXXwnciISUyaCK4ugad+0rCHdcMOHVjM73K8S8KkTqT1jmvhsLKCNG9k9u/HT5aWJoHE/jTWrnGLwWcH2GCMz8FcY9wroBE27d9NMJg0wLsXW9SL9+cpHdrwkUptay5sJFsqBy0L9vCGIcQSbu4+dK7OIY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XFbeOwb_1795922038;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XFbeOwb_1795922038 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 29 Nov 2026 11:14:05 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Saurav Sachidanand <sauravsc@amazon.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH 1/4] perf: nvidia_t410_cmem_latency: fix cpuhp state leak on init failure
Date: Sun, 29 Nov 2026 11:13:54 +0800
Message-ID: <20261129031358.2844305-1-jiangtianfeng@linux.alibaba.com>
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

Hi Saurav,

On Mon, 1 Jun 2026, Will Deacon wrote:
> Do you plan to respin this series, taking into account the comments from
> Besar and Sashiko? If you do, please include a cover letter next time as
> well.

Do you still plan to respin this series?

The init-cleanup changes in patches 1/4 and 3/4 still apply to current
mainline and already have Besar's Reviewed-by. Based on Besar's replies,
patches 2/4 and 4/4 could be dropped from a reduced respin because the
additional event update in the stop callback is redundant.

I found this series after posting equivalent init-cleanup changes and
have pointed those duplicate threads back here. If you are not currently
working on a respin, I can help prepare a reduced series with a cover
letter while preserving your authorship and the existing Reviewed-by
tags. Please let us know how you would prefer to proceed.

Best regards,
Jiangtian
