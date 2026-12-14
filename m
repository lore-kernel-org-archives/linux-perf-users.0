Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228530;
	b=fHbuT7rUVGJ7a8ElFMK27ez8sNBVbdrb+31nNNu5yyctRgRslpNLLgJ560EEJ97fVuSC
	 Byi7JPUGYyZ1pu31s/+cWnRP+wf+xvKMod8+HkAnqlMEwFSJWu0yHMdNl2aYnzvHnJtey
	 KnMQXZekJ49aQ7WOR1z9ynjnKlAZ1gCkQNeYD9+hR34bdwN3YdYHsv0Cko5nv0qYpIfBh
	 3xzajmx/kQsonn0KwmK0F51JXUH23WE1K9BHLaAQhUq89dhMRFEQdLnNbGT2gN6L9bUdi
	 rc0crfVYyeOifQczr5X4/+J5ohcVCoqyX0426IdI9rMsmxmDMrLJ6ily2FSkC6nyOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228530;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=VAmsUOxA0sWC1EfxnYdqJ2wbsqOMM071LqvKBDFsfgQ=;
	b=eagn3QXNgY47GL2mxDbIq/M4g6EvC167TjS3tICYgzaSFPkiVJQSdLl/ylYz85d7SUeI
	 nTkfMCTtKC93SGVfSF1l8qEYAOnqthY8jx67RZmVrSmwEqbBi95xgyM97yEKnwvP0vn2y
	 pc29ZObVnr0NRli16S4WNeSdq+y8gaxbvvw+KjC+uVJ8paUlQo0/uzOEXaNoPVYueW25m
	 fMXe2eYzReTIJMUEitCeQ1EJXo4aBGJLDti8KMEcFT21vIrtr7KlRG0/Xzd+F9fQsvCO7
	 ABLjMJRYuMECqBIWaSY+8ePwG2dmkRFjZAyMlUGmhJW1h9TWus6JMsKCdKdREhpXBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YbketdiY;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA072606A31D;
	Mon, 14 Dec 2026 06:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA072606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YbketdiY
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797228519; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=VAmsUOxA0sWC1EfxnYdqJ2wbsqOMM071LqvKBDFsfgQ=;
	b=YbketdiYp86OPsyHKnSjPuhGvED6UYO6pYWxXUsglFw9bMWZfuLqxZZgxYwuL+RiCYh+svGoCwwSuMsCvVs+kY9wOPqYHz41+4hYcPkmnZG03qAOG8qJ8V/0KDgbZXqXmR5Qu0HUurqAi4xDG+z6wJBvFU4+3g7C3TWYG7I8Me0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XH5k2mN_1797228508;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XH5k2mN_1797228508 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 14:08:38 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: bwicaksono@nvidia.com
Cc: will@kernel.org,
	mark.rutland@arm.com,
	jonathan.cameron@huawei.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH v3 7/8] perf: add NVIDIA Tegra410 C2C PMU
Date: Mon, 14 Dec 2026 14:08:26 +0800
Message-ID: <20261214060826.1564381-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260324012952.1923296-8-bwicaksono@nvidia.com>
References: <20260324012952.1923296-8-bwicaksono@nvidia.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Besar,

While reviewing the C2C counter definitions in current mainline, I found
an apparent overlap between IN_WR_REQ and OUT_STATUS:

#define C2C_IN_WR_REQ_CNTR 0x88c
#define C2C_OUT_STATUS     0x890

nv_c2c_pmu_read_counter() passes C2C_IN_WR_REQ_CNTR to
read_reg64_hilohi(), which reads the high dword from addr + 4. For
IN_WR_REQ, that is 0x890, which nv_c2c_pmu_check_status() also reads as
C2C_OUT_STATUS.

Could you please clarify the actual register layout?

1. Is IN_WR_REQ a 32-bit counter, unlike the other event counters?
2. If it is 64-bit, where is its high dword located?
3. Is the sharing of 0x890 with OUT_STATUS intentional, or is one of the
   offsets incorrect?

The adjacent event counters are spaced for 64-bit accesses, but IN_WR_REQ
has only four bytes before OUT_STATUS. Without the hardware register
specification, it is not clear whether the counter width or one of the
offsets should be changed.

I am not proposing an offset or width change without documentation. If
the specification cannot be shared, an authoritative confirmation of the
points above would also be helpful. Once the intended layout is clear,
I can help prepare a corresponding fix.

Thanks,
Jiangtian
