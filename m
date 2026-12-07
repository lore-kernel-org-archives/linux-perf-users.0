Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664940;
	b=O8EaNa5oD73YgXv7I62OLBfu+h1EPQK5GCs3sNhwQOzTtoGWai3OThjQM7pRYCZk6fbg
	 Hhzodlntou8kcCtvSLGPNoBbfHbZwzVadXXJ3jr5wRldclZJ9iN2hLH+YjYCKv99lJkZM
	 R/is/NAj106Y/h+9QS5cNNtKklgx1/0pGPlpqahi/Od034slr4iM5VV7aBUwitpgW69cC
	 Qn/n0esrDzD4+9mcXH7LUSVZm97pEkbic+VPiMDl9YSh6eGdqYTHpBvEa/tqA/rmAdXn/
	 D4sBU8fp+h7GaY4CS1gK8e3hNNuNoMxbOHxP3LNJJLX+Cq7+d7fkcwPQDW7HKdAdyMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WhXAxE2m/FBTN/Kq7MnTtt3bXWFl7WTGE0QZYEPKvis=;
	b=lKi8RV9FORi86soUQ0rVyKZhTAWhdRBX/cT+CA7CWIkg/agkO709KEbLHrydOdfF9DSw
	 SK28vM6WjHYTUYtT85wl1HPtUTeOOJ7jFJjXnMTf5S+cmFJr25DYHPGUDVZgXtktf9YkI
	 mLMkzagznoi9bQs1qEDZMBYUCg0yOIU3JusjsiOEd9dXQRF20Qf2EzQATIopiwWq2uBZJ
	 Ua6Y1XMlmtLW6cvO4QJ1emKC5xHpOXJe+CcTak+WhgPIbPgyH7rROeYsBGQpU3nuVd2QT
	 NqDLkopZurRradChQOYKCK9ElmblkJuzN+nUynppe0AWR8QyElKGc0wl6tj4lkQfTLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SKlkSEMW;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A883D606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 17:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A883D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SKlkSEMW
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b467581b98so28532275e9.0
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 09:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796664938; x=1797269738; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WhXAxE2m/FBTN/Kq7MnTtt3bXWFl7WTGE0QZYEPKvis=;
        b=SKlkSEMW8n/gFAQ+l8nhDeSHP1AUK+pGVykwHTjKO+EDSeYRC8G6P/GNdwEENLaNyR
         b3DNGDF/gSttAlBPI6wKeoEZoH9XBybVAD2pK1fSthOW4zVSfOUA7XmW9l/hDZHotrON
         WMJvyphSPA/IOkzR7wjFfEmTzom2HZqvMiFlP+yJ8NuscUQ/9wf0eCCrOObgRSTOZCB4
         RROk3Gae9iEQE/HPR10Pl0iveggSXJYoql7LEtkL0F2f2Eh4535RZl1O5mzaUiNu3r9R
         KMt182JoHFH8ddjK5IuZ2Eezr/pniiejGeHi+3KFem2u88SFVh1qWkEvxINKnioYZwjT
         NIZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664938; x=1797269738;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhXAxE2m/FBTN/Kq7MnTtt3bXWFl7WTGE0QZYEPKvis=;
        b=JDN2FVkneTzXeiOyDBj5xt2rFLfuGw3cuelmFHCR1xNG8MZBoVV7jyaWgWiT1beUWn
         bxVbW3eeUsqo2R0zxaIS5DqKlCpXOt05so0tnFqn3dIRFs8IuUVz7xhLLs0up7KmBpTq
         fwVYkryzT/yD/LNgSvij0eX5ubb0ko9Naa40p0IIEQa5/trvBs9P9MTWl+Eo9uGsDhdj
         YaKimZt51aVOJbpWWQ5TDPBGQM0KUn91qesPZN4pVMTh3r/BN6wI3PkbSR0dA6qWSIUn
         jnnNkvX63V0omd3m0U8FFHhOM4y5GrCTZclajcpMIh8MbS9QxLEE2OLXVT6PAXvPyrTu
         ZOBw==
X-Gm-Message-State: APuU4Z9slhS33vUZc8BHqFcf9zEca/855+9WUAeq5LuG8z5iwL6TtrGd
	VxqelL7e2dvWH/WMCawDwHCOsH053yxNTqUShj+5tll6Iq5e7FByovCJnRc9RozjWZA=
X-Gm-Gg: AZFdTZeM/GO9gjxd4xN3v6j0JgCHJSy0xmHUxvW/hREbPYpgOOc10w6D6XFeK/7480H
	+3fpHGqoIWl4ZdXvAHG8xiVRc3uaKzrOEBvZVK9TH6ER6/GaYkluHOcInD/NBV1qZ2q7A5ps6Pk
	zFwVJFKgQIqh2uNIHaKYSiL+43s6QoTR3e138PY7atgiUbw11TGAph5SwnQ2MMcY9oPo2M8HNcW
	rx6MKQG4wQPrguqN/uMYB3GRyFDZElipGwrSWYKCQZZTrAWlvKQRFUdljBD82l22WX3oNW4ee0W
	WQF9ztM+saetCrs9G4kwzDei25ixdfQ891fwx9taX8HJH/4mm5kI+z/75ggWPx1kFlMXo6xWFlB
	mw+ztqv43FG5Q3IyxznoRBkR0w6+7GT/GGS8v9/j7gnXogLzgJViaZMiFXZ6NC9JQelL56n9Aah
	pX/yWg6feb53BRGvaB6+B0S45th0CtKASdaAp6Vt1vjXXXzaEwARDn5T+nSxNh1tJwRv7iciPPV
	K+d2HTGy+XiV7yDEJW41rmx09ewAmPdTiGagOyTWlu+9pm/tolLss2+LiF6LfFhU5jQPtaKNpYb
	/wQ3KfyicK+N/aRO3zAMntNzoXP+EtK6GDtsuZbiZd5IQzNKbJvKAds=
X-Received: by 2002:a05:600c:6385:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bbeb91ec8emr212593105e9.35.1796664938187;
        Mon, 07 Dec 2026 09:35:38 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf5256sm4309805e9.12.2026.12.07.09.35.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:35:37 -0800 (PST)
Message-ID: <201c0369-4c49-4fab-b16c-01157ac81c4e@linaro.org>
Date: Mon, 7 Dec 2026 17:35:36 +0000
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
Subject: Re: [PATCH v3 0/8] perf: Support thread maps larger than one record
To: Leo Yan <leo.yan@arm.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 07/12/2026 11:46, Leo Yan wrote:
> PERF_RECORD_THREAD_MAP has a 16-bit size field and can hold at most
> 2,729 entries. Larger maps overflow the size field, producing records
> that readers reject.
> 
> This series splits large maps into records with a continuation flag and
> updates perf script and perf stat report to assemble the complete map
> before allocating per-thread counters. It also adds boundary tests and
> documents the format.

As the changes are they look ok. But I wonder how easy it would be to 
add a completely new record type or generic flag that allows for a 
larger header.size field? That way we don't have to repeat the 
complicated continuation stuff for every other record type that exceeds 
the size in the future. Instead we can just set PERF_RECORD_MISC_SIZE_V2 
when needed, and update all of the core code to increase the width of 
that field so it supports both small and large sized record types.

