Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798866933;
	b=PsXCSdoPEUy5+1QBdDWAUYV+MoRktSx139mOtTcCti9bLm34r1bvT+FW5jDuZCGDR2ey
	 mGmgZtuv69Ged4Ttk7/eqHrkHBvLyWhRFiWVvhJt+BUH181N/bPQHKON6qLPfNJa+ZtAV
	 HFARLo82zOA5GMYfCMBPil15JV0QmZdGDsKfn/c+Nj8mH8GO7LyZUHozl/FGiR4ARaohj
	 IQ1SKIhcUjXEIL0W1Zq8tbrUyvzW3Cq2HDryW5GMHjzE3sAN9fSdAofRqrw3l3pkoujPr
	 8zsWlPbSTYEJ8fOxItDRxGfI7/rdw8hVa28XNrSIy4eez4DWoUqiCIi/QYAG/YBYz9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866933;
	h=DMARC-Filter:Received:From:To:Cc:Date:Message-ID:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=iBQTOgsoWUWDTjr1kz2D4XJJTG3ztHt1D+MZmhG2T2c=;
	b=G4jwUmmn/8U5wBJsxREIGGfUkD3T4xLdzHlTpNExrC7VkZhNj+tep8K6va6PyBgEcAeK
	 CQ5vxi03sjc79cw7pkXBWgsUkdHyyVIo5xGk12ip5qBwqnyd6vazhwkIeL70B58jmrgiL
	 hEj8UOAnd6kGBwj+fY6U7QmniXFv1LBP22RUKX0TxOFuSEv0ZacO0m8ycrfihkawVqfV4
	 VmdDmPP1ryfO3eA3AcmS7uR9poMjdAaPaYE6fhm6etuRR8/u2oQruBc9Vt2WjZD56JJlo
	 E7OTTCHIRKM5TUYAgX2j0ZjcQnZtPcOSrpJ+XIzGckJ0Kr2TV8Kq7YP6xvSsEJrlFyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06829606A686;
	Sat,  2 Jan 2027 05:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06829606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABn8VzlhzhreE5nAQ--.11976S6;
	Sat, 02 Jan 2027 13:15:17 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To:
 peterz@infradead.org, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org
Cc: mark.rutland@arm.com, alexander.shishkin@linux.intel.com,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 02 Jan 2027 13:15:17 +0800
Message-ID: <179886691791.2755348.18093418153430528494@otcaix.iscas.ac.cn>
In-Reply-To: <179881814719.715276.3868636369212545825@otcaix.iscas.ac.cn>
References: <179881814719.715276.3868636369212545825@otcaix.iscas.ac.cn>
 <sashiko-outbox-294846@kernel.org>
Subject: Re: [PATCH] perf/core: use SMP acquire/release ordering for cgroup
 time and is_active
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowABn8VzlhzhreE5nAQ--.11976S6
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOT7k0a2IF6w4kM7kC6x804xWl14x267AK
	xVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26r4j6ryUM28l
	Y4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF
	4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWx
	JwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxV
	AIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE
	14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2
	IY64vIr41lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxAqzxv26xkF7I0En4kS14v2
	6r126r1DMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxV
	Cjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY
	6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6x
	AIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY
	1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUYU-PUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Please drop this patch.

Sashiko's review is right: promoting these UP barriers to SMP fences
adds unnecessary fence overhead to strictly CPU-local context/cgroup
switch and NMI paths, and one-sided barriers still do not make remote
calc_timer_values() safe against concurrent updates or per-CPU
perf_clock() skew (and still miss plain EVENT_TIME clear sites).

If remote perf_mmap_rb() / _perf_event_reset() callers need fixing,
serializing them onto the owning CPU looks like the cleaner direction.
Withdrawing this patch so it does not waste review time.

Thanks,
Yang Wang

