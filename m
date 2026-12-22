Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972517;
	b=ZDpki6kyu/qG6H9I1QVoi4BFw9kGvP4tR11tUAAdtSAO0Y3qEBvgvEffhZJqvU4eIyeA
	 QAvvp8h9EntVAZIR20Yuun9Otfspci8d3LltAWElK2TAWTDRdgUu2h8A5tGaPSA9UxtTJ
	 fFhd3/IoXUWw2yOHuXZHnlfcaF8xjVtqsRDg0VcU8816OBm8HMZynhpkYaoMbGvbMJzvb
	 uRcGzS7EkM4NxknyL7EqLQFA5bCcEfCAfq0xoz+rW7VHZqmJMMnNmckX6CctNd/GyUIWE
	 xadb8uhG3tauc0DntGLnIwual1xUA1vgDt7jEaxJDUz61QrLASEM67ajMuGdUL2cvDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972517;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=d7mpBOiHxUm4kb9vprXquClWDdZSbOYxuwFgjDXXJIA=;
	b=EEKJpAQe9lsU+Tng6f3yoE+FOb7YZnGQfc1Np/51Ja4XMN52zminrhORQwkZZw7dVPUn
	 YvEYiA82u19ZV0mkVIwjEqTtc61Z3NYjOBOSyei5OokGU9FoQgoz2VmkjmTPPYmi3y5/B
	 jWOpLLZawuO1Crk1c7OyN6ppfOjFazxwRJYjw6tZcFmVnVhbqMEqgZT1T6lN7aqIRXf2Q
	 Rmr/RyNggHvv7Mx/3c6OXU+1fLCB4uiplpSgFyRiE/8qKg7+9oijgWtdgphpHpR/J2jpJ
	 AOxPuYIwom0AEx7AH6siOTreQWxBdq3d2ZhhL+0gfYY7zOdDKFbg39NIqY9KoxrYMUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Ak1UweND;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FF9606A31A;
	Tue, 22 Dec 2026 20:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Ak1UweND
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797972516; x=1829508516;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=d7mpBOiHxUm4kb9vprXquClWDdZSbOYxuwFgjDXXJIA=;
  b=Ak1UweNDAf1OTw0vbaD2Mb4U3nHjXCcHXfMeFTKwJS2HUxAnHdNU3UPW
   AR1ID4nLC3d8oWUCWl6I4bqaLtlATWGAIYd53/tfJmPxcuaiw0kfYqeps
   0JFkRAhYYAt/ABBDaCfEWeK1VKP49sFdW2OH7KVaXqKebQV6whXHopkR3
   wIKcOODkRUfylh52ArVhVNgHnDB3Ml4pTxXipP2jjL4f7h3eOPe3LS7v6
   4i9WRoMiAsYDhussnHWzQxxZCyh5z/VRydQwV+GCFwPQAvErW70QBSRW8
   nIqtPywDH0LJOPS8gVHEpSYPx5H4ic5NH5xrjJlno/hVtBgeC1Xi7Pn4u
   w==;
X-CSE-ConnectionGUID: MBPiPvHFR+aIzFGWBfQ+lQ==
X-CSE-MsgGUID: /djjgIeNR3m2x7j5QmIylg==
X-IronPort-AV: E=Sophos;i="6.29,121,1794873600"; 
   d="scan'208";a="37239691"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 20:48:36 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:18337]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id ee10545a-bc09-4a6f-8f3a-b699d91ac654; Tue, 22 Dec 2026 20:48:35 +0000 (UTC)
X-Farcaster-Flow-ID: ee10545a-bc09-4a6f-8f3a-b699d91ac654
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 20:48:35 +0000
Received: from u34cccd802f2d52.amazon.com (10.106.178.20) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 20:48:33 +0000
From: Haris Okanovic <harisokn@amazon.com>
To: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
CC: Haris Okanovic <harisokn@amazon.com>, Alexander Shishkin
	<alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, "Ian
 Rogers" <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4 0/3] perf: Manage single-CPU PMU affinity in perf core
Date: Tue, 22 Dec 2026 14:48:20 -0600
Message-ID: <20261222204820.602207-1-harisokn@amazon.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209204223.2830795-1-harisokn@amazon.com>
References: <20261209204223.2830795-1-harisokn@amazon.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Gentle ping on this series.  Any comments or suggestions?

Thanks,

-- 
Haris Okanovic
AWS Graviton
