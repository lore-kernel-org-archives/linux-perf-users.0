Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982686;
	b=JQAHQ9cObryehOdS294/voGzLHf9rvElkgkRlplrbGgkaCkGlsd7CKZjuW77kX9RcuPd
	 /ZzHneAx/2LWQuc6elwsOt1ly4SaZluvc+d2F+yvKLpM7KGMmrcWbZfwR4iutM60JKXhI
	 RtXw5UyPiE/zaTXPy/kL732IoSf9YiYnZPKJRw234o2d2PFwMO5ipN4cQcrRcVkG3VA1o
	 vK5aWmWONobC8fjA766MhHxLKqjXpc9fuGFLPtLM53TyIIM9mZ4m5wUjrVpwlfkXrtnIi
	 M+yZNhPe9vmW7tfHV0v+0tvpnZUjsUuGN4LP6+oh2bZMCv6OsTe25O38kOkC3LJ8L0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LaKKsKg+YY0rRV4AV90TjVI49FkX40sUjMEPym1SAPc=;
	b=h5EoOPkDICD25f9ceGRoqX1o0Z03YGGIFDjMDAWzT4aeBGRIZF9/4bFbT7g9awzQKPqd
	 UGq8ipc7U4bsjmwOVQlDMmCWGugN1NqULhg17mPZVbw8TzhxFoF3k3JXA0lJ0x8FHNICm
	 5lfrt6Cn7u30JDY5sLnbgJi9kkDpn6UP4Mv+kzKt1T/ntx/wxAwM2E4jqoSiFpCwKB5bq
	 xVlwuNLR3kFhDKLh9/APbea5MwocBJmtjOpYUs56e0/K4++UHM0EWwG4Z2upyDMQNtUfY
	 TVe7nzbJAsffvIfETD6SR2I+09ikYUGwvmi5yiUH59T1HO63S0K1DEsXLs/b5c7tybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IV0+R1cW;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D45A606A6A0
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 09:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D45A606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IV0+R1cW
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492f0a1b685so292036f8f.0
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 01:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796982679; x=1797587479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LaKKsKg+YY0rRV4AV90TjVI49FkX40sUjMEPym1SAPc=;
        b=IV0+R1cWx/X6jm4G1WplaecrS/i4n1VCwigD9TfqhJTvQs15zlAWumd2IA8vMngBlh
         FZZs97jA4KZd8ec8WoIzDmHQzX+fNaXjl31mtQ2bHd6XIDT+Glpw/+Sfzb6uUvzdBaFA
         kTD/hzWrRqPUlRv3N7+2DHc31wMoJ8YhfcForOCJG/wr8APqmFZw0CjtyyM1V89C3M/Q
         0ZfCwMWfu+DRQB6daW4U9Dlo2lRJ7INk1ePwNWw4t2o/jLZS1dBUvlBC4nvzgq6J8R7U
         jwoNaJ4rXJhUPoBM6Phx5vlCPhlU4ddQSyTfcmnhQPLTYcFrGxq7r/l1+NFhqs08Z8+V
         BWRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982679; x=1797587479;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaKKsKg+YY0rRV4AV90TjVI49FkX40sUjMEPym1SAPc=;
        b=psEp/Ys/LqIFCqrArzSSKGdvdg0InT4B8FJNJP8WZeaJiasZryqUwlfbh2z5r3r0KE
         Avo9dPkamx0m3/ITYkDi9dnpdfpPyej1myiIkgX1B0QDjvn9sfQyczaDbxfDseoerL5F
         /e0gHJBWq+rvY/uN7SpJTQ1m6rFUJoUPdIfZi63UPzVH9Mf6+ux1+f7d9ZtObjwxUPiH
         aOgMinwnByfeGN5rWrXcsgkELtO5/95TxfXwkm1PKnNjrvbrxIBjoMmOcJoWCIskoMf1
         F2fgpRISPSX2OsTahhjevuYlebTaNPIng6tEMl+9rxeAYa6OIfICg9vNW/wmNR7NXgEj
         EPEQ==
X-Gm-Message-State: AB4q+uHJP75qAZn0/qUIViW+o1pCzNL9FsWE6uEwZoAfsUx58BlDXaWA
	v1W5GWXDqepJZAfgJs0EC3pyiHdTG0v7ulbywz6KE66bfadT8bws0kqMufTEiwiiAQ4=
X-Gm-Gg: AZFdTZfQXK8w+YmUtYT5Kzt5Wcc4Yg9jWO6oSZF/vLQvrmqN2+GmT4q4OC5viKMbApk
	Kb4W7s79hU2jiSX9zol5Exfrj/ohLnWcj/D/so7PBcx2dxv0ditvStgS2NRUwR+DCs95CT1D9qv
	bdg23dzqZpDigp6T/fpCNL6tRVt2xan5cxE4PXXKQQiqQC/ZHch9rezMlmjVaJ+n2rrQj0c18y8
	HwEtxFshv1nm1Ae34P6TH2KRXON60/DBc5gmvb35gXSPaouRCrxUzc8k7yZuS71jh6eivWjf+1A
	tWiHWcuo3guKxk0iPkXyiV4dNxQKsaHoD3p1hAeRTB1Npos8Vr+KFEiM2UzTV8FMda9AR9pQx1g
	r09EvRK7TifsGm/F0rV6QLFN4FS3OPJZ5mSnXhWfdYnvbrsQlWUbb4aAg9nCVrkojkIBsY92HMm
	7Gu7lIFeFmWpKju2U5QXgcPoR/CZC5I7fYh7nvfuxRiTKpfIAaA8ZBEJeJmB2Kc5BvM5wEjjTdD
	EcgLk9NZsS6mYx1k2YDsnvCBXsXxKJ0Fweqmw5AUJuix8xOFKpd87vosisxxalLRS9JG3dXMETE
	pz6IlT6FlKy/qpy003pAI2JW+zBsWa00E1mGDbth8ngJ/DHBixiqPrA=
X-Received: by 2002:a5d:6f15:0:b0:4a7:c7bb:5291 with SMTP id ffacd0b85a97d-4e33cc9cc47mr3228191f8f.19.1796982679508;
        Fri, 11 Dec 2026 01:51:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79946sm4197902f8f.24.2026.12.11.01.51.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:51:19 -0800 (PST)
Message-ID: <cf26a893-159d-4f4f-a4f8-4bf951ceaa90@linaro.org>
Date: Fri, 11 Dec 2026 09:51:18 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/13] perf vendor events arm64: Update to latest json
 source
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org, Leo Yan <leo.yan@arm.com>,
 John Garry <john.garry@linux.dev>, Mike Leach <mike.leach@arm.com>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
 <sashiko-outbox-261526@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-261526@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10/12/2026 15:56, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 13-patch series:
> 
> - Patches 1, 2, 4, 5, 7, 8, and 13: no issues found.
> - Patch 3 ("perf vendor events arm64: Update N3 events and metrics"): 1
>    potential issue (1 Low)
> - Patch 6 ("perf vendor events arm64: Update N1 events and metrics"): 1
>    potential issue (1 Low)
> - Patch 9 ("perf vendor events arm64: Add C1-Nano events and met..."): 2
>    potential issues (1 Medium, 1 Low)
> - Patch 10 ("perf vendor events arm64: Add C1-Pro events and metrics"):
>    2 potential issues (1 Medium, 1 Low)
> - Patch 11 ("perf vendor events arm64: Add C1-Premium events and..."): 4
>    potential issues (4 Medium)
> - Patch 12 ("perf vendor events arm64: Add C1-Ultra events and me..."):
>    4 potential issues (4 Medium)
> 
> Detailed reviews have been sent as separate replies to patches 3, 6, and
> 9-12.
> 

Will try to get some of these fixed in the source data.

