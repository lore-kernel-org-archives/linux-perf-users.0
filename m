Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417563;
	b=zJStnhYsOUyt/SOaA1ANksGR7v31jsKwgXBQ3VoheMTBLkeDfgXvGuAkt/Oh7eFjHoRd
	 /kqWWC0olKqjIUtnOq4NPQBm/D8MR0m1Hm4myTmEy1bOSrURoLkFnYnfngqs2A8S4HDvE
	 BdjhRg5PdGQpMDh+z8OiRo1OTmGEOMOQ+B+UH3wAC9hUMvkct6IWh5HcRIL2M+zs3vEqA
	 zv5k+j5cUSMivP9USx/mFJiN92vbyi3uk/ZJG4tEqQcVuvPgQ6Fz3DkqhJ9gFduXMbPGU
	 r1BMYCGumy0P1z/8xJ+siX7ZSjT0QCEOUvhH1wEjQwYju0tOt8clmVphYQ7rHm9ulVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kzGH9+IfXKe8rCGm7TxrMFstqsbZjvJaIFQOGQrO8Ec=;
	b=ECaD1ePT11XTVhRtPbtOJLjcyYk4CqV59PNtmK/Yhy8nCoU6TawVLdBPQbJCi/gkHv2Z
	 dE9S8P8woL8uFrVV4zfpElgkRWH4BEbT1oXqtMDsATnMp0nY8N8HXGNHDV2Gf9ET7FazE
	 ZEvk5+JzGDnamUD0hvhiTTsyPZ1X4cLGlS6tPgklIFY4HungdF4sUAqR7v3XsYTHD3JQb
	 f2S7OkPnw5WtwlZ5in6MJYkZJITJgqBy37WgQP2QWBWkhylPqGobth4ih6wPZWLB5EXK9
	 fYY6a5icJC1TEvvR+JpDaIRKNq5/VyVgD5AO+i7I2tV94GWkUcCJsLbXRwlMaOUx2rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=At3CJzTn;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9595B606A320
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 10:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9595B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=At3CJzTn
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so18070555e9.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 02:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797417561; x=1798022361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzGH9+IfXKe8rCGm7TxrMFstqsbZjvJaIFQOGQrO8Ec=;
        b=At3CJzTnnqSRtXIiEuwKYROgO0wLBnrdjTqa+Gw7V1zxYJA5T9PBuzuuRUPGiO8fwX
         N2EWyW7TBMayB4lM9l/AaJ7SWnNG97twSXioMLNZe+JOE2GQl/5FJbhYbjJWVLL1J0W8
         9gBADmAc01XYRRyeghXd7nFxLIFvkJSktFYqDfjaSJPtjBTGv8aW1QsE1qAeISJ8Hk2J
         J/0PQ9TA9QZqPjLKRKMYQIG1LVyqdbEdGhnwNm3+m5epUdCOHsMdaLy+ldip408cpwEt
         +LvQicC4u9DDxSQePmHyVZzUoShNTR4TH7fZZ5k8DC4vu92zrMpProl+zueDQcZNIohw
         ZNSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417561; x=1798022361;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzGH9+IfXKe8rCGm7TxrMFstqsbZjvJaIFQOGQrO8Ec=;
        b=whMSIlhM96MVLC+A3VXynJJkDn0Sh5S0eCUOtjNoV2/01uya9rIUbXziMiQ2V0zgGY
         rku5/IvF5d52upkLqvd7r/wX6oCQp+qFcrZUjJVCcxAlzxQRHF9jnDecI0claaeUOQli
         6YioNNQr/i3S5RCF9K/HxScHo7AXsRDWuxcznDI1efdH6p3PeAphA2fSvSxovfyi741K
         YeOx77dgNSvDOQ1l5y1/fEJRRwbetTD9zxCCIKQWsCXgyacE8x15eLYs1xSUGOKm7FXi
         4Y9FeiVnQ81swYXO/TcQtRG1I3rWLzgYibTZ0cJkx49XtGywpog09q48oypAk3BNlJUe
         qbKA==
X-Forwarded-Encrypted: i=1; AL+hErF7gP61Gu5rtaTTnsAKzhm0krAf3QMKB9Um6GIrRaN/hvISOYcCQ+B2bzvk6N6+mY2pm3wUp5f4TfNFkk9cZdqA@vger.kernel.org
X-Gm-Message-State: AB4q+uFdFUdxHZ6UYgd6yvIHvirdNVBeD1eZzkdg2LQDQj5lrkUsnJ9X
	VSe/YDFsWR0MxBnRKudITWOFRF1ZKbUTmuTprjVCcRBApP0IcTeUOSon6Qlrt5nAqWg=
X-Gm-Gg: AZFdTZeFwnenQG90MCfUZgtY1CgP3Tzi9UwKBO+6Zn6100MusTtkJ2iYYM1yKYigGtt
	5cN0ZGzAqhgt8H2TIMBfW9D18zBwyD7OABFQ+6LfCSPZQoTnxTyMQKjjgye3kM62AYHzWUwPU9S
	WPR2FZ2FMMPFH1e6gjT43isDvGNBlbrkSTnd2Hj179YduYHnOHvnhEvVlnstRbvbv87rlotrAgF
	anIzHkIT7I85tASS/FiZckSnroRjBn2PQ8Vg3aglp7ZRAc0C7S16UaiaMETRP65e9CcNchlXcV4
	5ipvBCh5Y9JIskcHc6g3HA1ZHvPQZhVi7ysao4d6MnnDfesECPDadWqApzUqbAX8n1gEtjdC2SZ
	uzfH5uVQE5FyZ1qvK/EslvArIDl+bOABIhP+ip6m823EYHeJg7ko+mUAzx3XfmOzHwufdAehDI6
	q3ezzLg4alnYA493x/ZMI7eBTEXXncGLX34OpmKcuQNSKUYY6DpOalCXGB+KX/87sbB199oVb3t
	KbAhYdm1MBLB0ImqL+/d3THTKiJb4/zrgjGujRWDuv3jjimGK2Q/+ku9f3k/yZo4k1iOcSxJngk
	+1Q3JYig/1HKDS3nLWAmUFedwotT8vJeaq10fHDEcK7ohL7HMSVLXH4=
X-Received: by 2002:a05:600d:8401:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bd936cfba0mr28873735e9.34.1797417560947;
        Wed, 16 Dec 2026 02:39:20 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm133344785e9.14.2026.12.16.02.39.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:39:20 -0800 (PST)
Message-ID: <fb764421-5998-445e-b700-3410c8c699b0@linaro.org>
Date: Wed, 16 Dec 2026 10:39:19 +0000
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
Subject: Re: [PATCH v3 32/36] perf test cs-etm: Add a Java JIT source-line
 test
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>,
 Suyash Mahar <smahar@meta.com>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, coresight@lists.linaro.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-32-ded477841da5@linaro.org>
 <ayHQG4AHp6PKYiHS@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <ayHQG4AHp6PKYiHS@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 15/12/2026 23:41, Namhyung Kim wrote:
> On Mon, Dec 14, 2026 at 03:01:37PM +0000, James Clark wrote:
>> Record a deterministic Java workload using the JVMTI agent and check
>> that the decoded source lines match the expected sequence.
>>
>> Alternate fresh class loaders and request garbage collection to
>> encourage address re-use so that we can test if trace timestamps match
>> up to jitdump events.
>>
>> Signed-off-by: James Clark <james.clark@linaro.org>
>> ---
>>   tools/perf/Makefile.perf                          |  4 +-
>>   tools/perf/tests/shell/coresight/java-jit.sh      | 78 +++++++++++++++++++++
>>   tools/perf/tests/shell/coresight/lib/PerfJit.java | 82 +++++++++++++++++++++++
>>   3 files changed, 163 insertions(+), 1 deletion(-)
>>
>> diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
>> index 8e69c3570644..0eda7b6451aa 100644
>> --- a/tools/perf/Makefile.perf
>> +++ b/tools/perf/Makefile.perf
>> @@ -1065,7 +1065,9 @@ install-tests: all install-gtk
>>   		$(INSTALL) tests/shell/base_report/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
>>   		$(INSTALL) -m 644 tests/shell/base_report/*.txt '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
>>   		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight' ; \
>> -		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'
>> +		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'; \
>> +		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight/lib'; \
>> +		$(INSTALL) tests/shell/coresight/lib/*.java -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight/lib'
> 
> Nit: `$(INSTALL) -m 644 ...` would be better for POSIX compatibility.
> 
> Thanks,
> Namhyung

Fixed

