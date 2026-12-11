Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006812;
	b=wyILzgzDqew3DKH1CSMNZ/7YhQ6zU1hCePWMXWRGdj+kzfOQIY2rlXuFH+H4DxRhytdD
	 Rh73N1K7cHnFXlr/lhSHWAd2QPhhamT53F3tbKI8ysROq8PKZtASi9HEJPoluWxxBaSBl
	 NOiPDs6IUyR97wDfzU+4xfJ1SHacrzlyvccT60scQ/LzI2CWqboIKoxIsXtukjnRhMZmE
	 C4Zz7dFLtSK5aQPcgjZbu7RdKVbp6MMWZlh7P6EVhvJoFJ5lcx1jWdSo4r+Tig2/TsRio
	 /xxfymcgVQeh7TAU/WrPVx0yEUL7S47gGB+xHtZf6nyoR75kG1WTQEhd/50HsZ7eZ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CGE8QAG14eIuCVtv0OSX3p5xZ40+Z6G4dQ5V+pm4HVc=;
	b=p9KLw7jBkCw9KfCvB1vYZ25hEDW+IZJLhb+RFlbDouRoqUkvFDLAXE3IXJut7ItjjTXL
	 /EBz9yW5AvnAoqUF0m81ZfDOQ5pykZKgXshOzGz4H5HMrHpW+2mTSkd9hlI+dmB6EV37/
	 JAM6lA/4qYKw3in37QIq6DpANmn9dDPuJvPqeKKZp/FOTsDI+1+S6ZNy5gJrwIE7aCQtp
	 sRQVVTKQYmc398+wU27L6aLDWVrS66m75Lm7T6POPZjQ8gukwqtoCqc5p0nq6jt46poXJ
	 IDJA0Bs4SlMPToqj9J47q2iUsmPCc9LqahrJYcrMIwVQGUAUUHEKB9b9mvSXQJK9ZtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DLgLLDYv;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549E8606A327
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 16:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549E8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DLgLLDYv
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa5103so667991f8f.2
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 08:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797006811; x=1797611611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CGE8QAG14eIuCVtv0OSX3p5xZ40+Z6G4dQ5V+pm4HVc=;
        b=DLgLLDYvlp+Zmee5Zu/LN+4inCJjko/pDP18WDDOh0KSnYOWlHEad6TTz2XECTFfF5
         b+t1n8cggV9udyjpEweX/c2T5l57DERKNW8TOwkbCf1irwPOBCPqh1y7Wm6gmYj3jyxn
         NF8vsz8sxWzBLMefTUKdCDHipHWTGILcbt0GpNgZX2EADPobhS4yjP/klR6aDEkcNJuf
         QzhUyIojtYJTZuJAR/S0lbcZpmoEmTPtSF6Tok3TDL5i8AobRJEiQzepO4rRcRFJetlC
         cwSaKzVyUpIGE6kOr0I3C5Kkv8f/BaKrVb6Gm2Ih9ga9xTb5BkIk9ecpxyPj3awf+C9d
         AaPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006811; x=1797611611;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CGE8QAG14eIuCVtv0OSX3p5xZ40+Z6G4dQ5V+pm4HVc=;
        b=ze7CiJk0uwhBO5viakeb+Dm1wJPdn8Clb6xxVSnDcC4ibttSOdVM9KoiAdnrGAioRW
         SN/BXXz0QugpDDEbYGLMrDHCXYB8U46Qp1snOC7iDvnQa9UKd8wuP/PFHj3Mt6txLsb4
         6de6Ji9sppsrnT8cJpziyPoduo9DdPk8eNMSfFgaQ9wPtI+1AVSsa2NfBZZWDDlAYdxl
         NyLaNC4/xHQk9FanUJievChMKmFRTfez+VvgBq5sgSD/B22PU7EZjuKcJ7RlaH0vCTqi
         Tdrn93yaXmJxIbAb40VWZAHY61HYiUqBgQmWayy9Vj6PTOM12I7OArF3JxXHrc6llej2
         kxYQ==
X-Forwarded-Encrypted: i=1; AL+hErFbF95uMC9rGeyqyo65+/f6DrV8/Z3EPv9SMd3eegImA54IB+U+hoUr8gMf05Dt9sRxbFauikriSRz8CuUjp5wn@vger.kernel.org
X-Gm-Message-State: AB4q+uEmHuVE3Aqp0JcBgSu8/0Finm5D9Dhy1KxomrdeNC4j3Xxcdh41
	grWf4QJ+pPR7XBS0ZTuC4A4aNzD6C7OSrB5SSo3OWbyS+tn27W9LM5PqsosQyN1EOX8=
X-Gm-Gg: AZFdTZcRFRGzAPGVzSp1+YLahO051/jlQ0xR5PLf2YuFYKj9ttPI1a/NW8UukAyFhC0
	5UcOMqDsooCLjWnjZDa0LMIB0vItfRYOzvNJ2LXmbNgsrZneZg0CcpnaYpBm1zI2EC1QkFJcikk
	XmqawzJ3P5wCMXyw9uH5QkDOeN2c3+iY/e6J98jt/eYOO9RgpysXwpd5nU5NKOpNtlz1jreo4bp
	1KxwOvkG8JfnGCIRJ0a8ujrLu70DOe2surcARn6q2LkQDOhIq+zhfFrjI/mZ95Efm+10SHiiUV5
	CPN9gkSGkxxEL6PFQnOl20XxDSh3ju5UdEpOeTbmlsy0WcrDsGjj+w4CTeEcv04rCFIq0gvynnT
	GfE2qARDbl2ZZsK5ENas3EKS7yor5RIxc9bTWrJKdrau9y81hB0AU0RuqMIp/qlom4N8aLOfS1R
	0H8dH0aCj+a8xBnKSX3gO29hXGp5DyB924EhpFKl5RlgHWKlw5PRpwGjHol5DIs4/3zzLWUmO33
	ah9KCK0dLC8xUawd6UQNQQRwUtY3ZiGHIRpwjCxYLAmoiaaUCqDbdDDhzTJdYoFvXcx16MpD3rS
	H0MZsk3onTi3tr/8uZ+BBxxZoV6kBjL76A==
X-Received: by 2002:adf:f2c8:0:b0:493:2eb8:e7fb with SMTP id ffacd0b85a97d-4e33fdafe9fmr4113884f8f.41.1797006810708;
        Fri, 11 Dec 2026 08:33:30 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm8330698f8f.39.2026.12.11.08.33.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:33:30 -0800 (PST)
Message-ID: <c97dffb5-a8d3-4b05-ba5f-e8524c0237cc@linaro.org>
Date: Fri, 11 Dec 2026 16:33:29 +0000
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
Subject: Re: [PATCH v4 05/11] perf build: Avoid copying pmu-events JSON files
 into OUTPUT
To: Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
References: <20261211022943.4144106-1-irogers@google.com>
 <20261211022943.4144106-6-irogers@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211022943.4144106-6-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 02:29, Ian Rogers wrote:
> Out-of-tree perf builds previously copied all ~1,013 checked-in JSON
> and CSV files from pmu-events/arch/ into $(OUTPUT)pmu-events/arch/ via
> dynamically generated Make rules solely so jevents.py could read them
> alongside the 137 generated JSON files (legacy-cache.json and
> extra-metric{s,groups}.json). That also required scanning $(OUT_DIR)
> and running a prune_orphans rule (which needed multiple ARG_MAX fixes),
> while in-tree builds wrote generated JSONs directly into
> pmu-events/arch/ and forgot to remove legacy-cache.json on clean.
> 
> Write generated JSON files into GEN_DIR := $(OUTPUT)pmu-events/gen for
> both in-tree and out-of-tree builds and pass them to jevents.py via

I wanted to do something like this last time I had to fix a stale json 
build issue so seems like a good idea.

