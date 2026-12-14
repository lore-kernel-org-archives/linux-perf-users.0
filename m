Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221711;
	b=W07dekupSiHGlNyK51Tm6jxzgWRPTyt7D/sGEjDKYHjPW+u62c/S8d3F/C52CvSKs5vn
	 LAqsEQLvW22X/+x13maJsDY0KOHM+ShnJuVbwasvjvDopj1CsiD/WLGVpS7KRSoC5mmWl
	 R7P23KytQ/hUSo849dW8YYFcFK/9rzn6Q5Fi4DSMGm76EQASfXxwlY2lJW5/tRTUEHp2M
	 BYGuHMgM1wRzjcs/noahz13hzzGgCzdrKap618wLhfn3Aa1pFUz5Q0vB9HumfiTr7Mphc
	 9jfIpQwvFOyLThsqWhfQTJwy3HRN7fGsMtQkNsT628U7ELVPdNbcfLWomiF6mtVuxBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221711;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZT8IhUy/VchZ2yfNztEF752EfMI18amjuwv3FJmM24g=;
	b=SKx+8ljnbGlaa+IF3AstzHR1LcdJIX0UHMEsHTq7AMQvSS6VvAPqkd1MPuV5BMMLNr0F
	 pusTZ1ERubVRmv1l1Zn9Tr7DzRXxc+RdAgq1DWKMkiMSOVwoYVsHXO6c1+gwEtHEzOmYY
	 uPx5pP334grcZvldttlNzaAW9JyekxvMVYzuNy5VSfNdvgDBaFfgYwsR4PCTDxRpvq9F2
	 ZBZugzz+AN2hfCRxBIM/o7EvkuWADZrz4IW8g/FcgKRYE4huFpyF398jYlNMQ3J5ecliq
	 BnRDSEM9oW8jZXbrGmO11iYxWMdxAdi1Mli3Il33V+gnmfvahdTvlOgaMsLN7kQ7Clg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IZofPFmW;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94349606A31D;
	Mon, 14 Dec 2026 04:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94349606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IZofPFmW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZT
	8IhUy/VchZ2yfNztEF752EfMI18amjuwv3FJmM24g=; b=IZofPFmWXF7T9pTQ00
	h7PwBCmBekZ293A+HA3nb70CfgDG3ycEgGNdxAXaQu1k8WbtiS3tqmFl3zdDb62H
	P3IpPIxCg712F3ClUALw8ktjijhG1xJhCrTS6WQD8165SbhWoQJST+V06PC+vWIJ
	ZkwWdMgnZJJX8RZIrEFPu7ZjU=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDH17AAbR9r0herLg--.26942S2;
	Mon, 14 Dec 2026 12:13:53 +0800 (CST)
From: albin_yang@163.com
To: sandipan.das@amd.com
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	ananth.narayan@amd.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	irogers@google.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	peterz@infradead.org,
	ravi.bangoria@amd.com,
	tglx@kernel.org,
	x86@kernel.org,
	albin_yang@163.com,
	albinwyang@tencent.com
Subject: Re: [PATCH] perf/x86/amd/uncore: Extend num_umc_pmc to fix UMC discovery
Date: Mon, 14 Dec 2026 12:13:46 +0800
Message-ID: <20261214041346.3868520-1-albin_yang@163.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261007152746.3658877-1-sandipan.das@amd.com>
References: <20261007152746.3658877-1-sandipan.das@amd.com>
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
X-CM-TRANSID:QCgvCgDH17AAbR9r0herLg--.26942S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUn2-nDUUUU
X-CM-SenderInfo: pdoex0xb1d0wi6rwjhhfrp/xtbC7wH9oGsfbQHQ6AAA3T

Hi Sandipan,

On our Zen 6 system (Family 0x1a, Model 0x51), CPUID 0x80000022
EBX[23:16] reports 0x40 (64), but the 6-bit field makes the kernel
read 0, so no amd_umc_* PMUs appear.

Applied this patch on our kernel and verified it fixes the issue:
amd_umc_* PMUs are now enumerated and perf stat works.

What is the current status of this patch? Are there alternative fixes
under consideration?

Tested-by: Wei Yang <albinwyang@tencent.com>

Thanks,
Wei Yang

