Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416343;
	b=uECzUWtiplejG4oI3qwtCLQgRVMCa3JERugqv7HlvMcWDH2qdRmQqGRp9hZe1uBfQSB6
	 LgLG3+u93pSH8vrAr+a3E7HaNyBpCoMsppIelxs6Q3V/oaTTPzORl77FHL08p4YTTwtAM
	 RNoWRaq21t17Equ9A7NskPaxw4P/58ce43MUfZTzwvGvp67peLk5iYbsEhLlGyS1ZjPW6
	 qr2as2yI4j+mo4wIZDHPegahaThu5QIO0UmIMkgkWj9UiAkAjm5x924xJfff3uNE4SMpt
	 e8UAz9PxEsgxuepqL/xVGo7PZuIoYTbpCUmzAGmHBD2mNgwj0L+R9VEf/Tg8TdILfuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HaL3nb6jPHFokqlBgRMC4a6fxBeqCc9xysNrHkbi6OA=;
	b=ZbYr3Ay/JpS7kO08Q31pfpdq3kU8DFRUtWauX2xcRJN8278uz8QeiJvJDPjrShffzzc+
	 5zDD0NZ3GT63L6g16fOPhUimRzEkErySXZaZRMbRWGsznoeOcWedEUsHoM+7LGib5Ow51
	 Aj/+wd2sn9ltC3y80hjNNP0ncVZotMKuHKaX8mONl6BUHd9fpBOB2QTU03XdX2H09UKoi
	 mtiPQNv29OQF8QAc9Y+N/LjUX4PGW9MZZu5kAxL+9pluP6tCbtqWCPvonmjpuCGm70PRl
	 7l5YkzEGoOxUFLw56M8yUnkJLyYOWriw0MzBr06E/mqAMGa0nlh0giHogC6SWNc2pbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Ur/Waxml";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F56606A320
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 10:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F56606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ur/Waxml
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1150925f8f.3
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 02:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797416341; x=1798021141; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HaL3nb6jPHFokqlBgRMC4a6fxBeqCc9xysNrHkbi6OA=;
        b=Ur/WaxmlZNQJLnJwQJ0eHafm0bp9hTAxHM7pwBX8JnqROJ39mWktO/ZdGFFZPz16Y4
         dtvBA3+jPruZWr/CGXdNva7I/iluolmDG9RZteG/KfXVm36KVKmYkTSuFVnQxWLyuZhp
         7HqNhwSoARGOA5CXp/moscru8tpUlEFgVvTO6Uyi6EZ7wHGlyTUCKKvLlj+o5LLxC+Ml
         2HVsYz5Sx5R+o5bwTpM9Os0IlBy263fxBkQA7fk/FzYZyZOVddXs36Pq/gU6C5J+dKqd
         IBlaOTd6XnKvMasyHCjA4l/OL6/NTy1q+uae73+dCSm9smLWApXolMFZbFFoLSescIzj
         ZO+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416341; x=1798021141;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaL3nb6jPHFokqlBgRMC4a6fxBeqCc9xysNrHkbi6OA=;
        b=IvVaq9zt5O0UQl0B56C6r0R5XUzP+zIq90kDjsfxX19iCOQ6S+JVJB2Rq/rHQudWzf
         YVwJHWMQDa4NTRo2Kren799V0667RQagrLE9O0ulFBrDaR37g4PZWcQt06gLTFUkwbRB
         CfkgsnBbHzXdmn/+uBXDR1JQOUtSlLryFSOTk7IYySdXuY+hqIyzhCZGkD46GEvHVhIr
         dyh6W0ZEHyZyBLrIQMSFd4IDXCyRFXmwLiwvJgupWLHeNesy8odJ4Yw41/gpPOHDUqQO
         DSj/hLiQwe6m1XzmO1YEq7lGM5FufrwCLhpAYPzoI1emXFphTy1AD4Z7lmupTrRCPpCz
         fa9w==
X-Forwarded-Encrypted: i=1; AL+hErHSXGb3YHTlcVrZj0DBNtU0PlVbFADS8u0JaiSjoZFa7Eo/Eu8v0/LH9JpwZEIC7CxwJkpuAYtP+VQLpvps7fzD@vger.kernel.org
X-Gm-Message-State: AB4q+uFKCWDfgpWim0oILiJIWqmONvfDA5bvePu/JaiPVC/jBohjiRX+
	ndQDoVWsL6xppTdidmnqYDYlolHBcRFJYZp1Djv270kLYXNv5DIjqGJzttGBawnvSHg=
X-Gm-Gg: AZFdTZfeo533eFUCGt11V0ApaDKCm3QJhW1+JpzmeWLB+cFs15wAS0l+zBySVlOznSQ
	qgLTqVEzP2dyQbhnx84+5Sfv9jDfgqz54LipkFB10CydGi2oRT3gKuuCypthnTWXlL5hTrybfHu
	rQ8ubPwnbwXX1ZWyZvoC4vQ1aH4oWU2wO5JmZiMS0WByZct4u0jGSQv2jQgaIRFdZJqsqoj4s1i
	R+kIPTLFAC6R3NiGRf3yu/ZxhYF7D/mTthQCHmVKfaeEDAD5/iAgbiuNfa8hEZywRnNjxUEup4s
	uGVin1zveGHBEn1n0WUfHwWzhy2NdPeeSrDESrbcShLhgwXw72oBEdXltyUyLiIM3QfJVJxTTe2
	4nYVPup7/Aizj/+2FCvF6ZiMA/Ya5RT485drTpGfOZJbFzr6IHbT0l3fM+Wybqp3ggurhdk5O9u
	CNFE6Vc+E78QOCF6+fkE4BpT18PtsryQ8gAa62hp1iRzVEDD1uhXKA1MKegXhwXfcAx+jG8fLrq
	7toJucxR+zv1rc4sc8e0qNDiKCuYaegPI4oGx60wYOca6ZB5oMntpc/eWWMcuDX+eu/jMzSsHS4
	Tp586ljsbFtxEoBK8PQpVrW7QWcPXMKQSCWz+9bmaJIp3gYqyEoUVpkbaOV/qNSC3Fl8t50TWXf
	e
X-Received: by 2002:a5d:64c8:0:b0:4d4:1345:611c with SMTP id ffacd0b85a97d-4ea7ad5ec01mr3420730f8f.2.1797416341062;
        Wed, 16 Dec 2026 02:19:01 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm4501217f8f.54.2026.12.16.02.19.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:19:00 -0800 (PST)
Message-ID: <77da8cfa-a121-4486-8675-78aa95be013c@linaro.org>
Date: Wed, 16 Dec 2026 10:18:59 +0000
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
Subject: Re: [PATCH v3 28/36] perf cs-etm: Require OpenCSD 1.9.0
To: Namhyung Kim <namhyung@kernel.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Amir Ayupov <aaupov@fb.com>, Suyash Mahar <smahar@meta.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 coresight@lists.linaro.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-28-ded477841da5@linaro.org>
 <ayHHX0tHyEpvAlb7@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <ayHHX0tHyEpvAlb7@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 15/12/2026 23:03, Namhyung Kim wrote:
> On Mon, Dec 14, 2026 at 03:01:33PM +0000, James Clark wrote:
>> The new version has the ETM4_OPFLG_PKTDEC_CONTEXT_TS option which
>> re-orders timestamps to come before context packets. This is needed in
>> Perf because the context must be processed after the Perf events for
>> that process.
>>
>> There is also the new API to clear the program image cache which we will
>> use in a later commit.
> 
> It seems opencsd 1.9.0 was released this month.  Isn't it a too tight
> requirement?  Many users may lose the support with this change.  Are you
> really ok with that?
> 
> Thanks,
> Namhyung
> 

I think no distro is compiling with OpenCSD, people are only making 
their own builds of Perf, so they should be able to pull and build the 
new version pretty easily. If it was in distros, I agree we'd have to 
wait for the OpenCSD package to be updated there first. Unless there is 
one distro or Perf release that I'm not aware of doing it?

We did discuss a fallback for old versions, but after the refactor it 
would basically be broken. The only way to fix it would be to have both 
refactored and old versions of the decoder in Perf at the same time.

It might be an annoyance but this is a one off big change, and it's 
worth the temporary pain IMO.

>>
>> Signed-off-by: James Clark <james.clark@linaro.org>
>> ---
>>   tools/build/feature/test-libopencsd.c | 4 ++--
>>   tools/perf/Makefile.config            | 2 +-
>>   2 files changed, 3 insertions(+), 3 deletions(-)
>>
>> diff --git a/tools/build/feature/test-libopencsd.c b/tools/build/feature/test-libopencsd.c
>> index 4cfcef9da3e4..cf4f086960f3 100644
>> --- a/tools/build/feature/test-libopencsd.c
>> +++ b/tools/build/feature/test-libopencsd.c
>> @@ -4,9 +4,9 @@
>>   /*
>>    * Check OpenCSD library version is sufficient to provide required features
>>    */
>> -#define OCSD_MIN_VER ((1 << 16) | (2 << 8) | (1))
>> +#define OCSD_MIN_VER ((1 << 16) | (9 << 8) | (0))
>>   #if !defined(OCSD_VER_NUM) || (OCSD_VER_NUM < OCSD_MIN_VER)
>> -#error "OpenCSD >= 1.2.1 is required"
>> +#error "OpenCSD >= 1.9.0 is required"
>>   #endif
>>   
>>   int main(void)
>> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
>> index 576afb8ebfb6..45f6d54197b5 100644
>> --- a/tools/perf/Makefile.config
>> +++ b/tools/perf/Makefile.config
>> @@ -534,7 +534,7 @@ ifdef CORESIGHT
>>         endif
>>       endif
>>     else
>> -    $(error Error: No libopencsd library found or the version is not up-to-date. Please install recent libopencsd to build with CORESIGHT=1)
>> +    $(error Error: No libopencsd library found or the version is not up-to-date. Please install libopencsd >= 1.9.0 to build with CORESIGHT=1)
>>     endif
>>   endif
>>   
>>
>> -- 
>> 2.43.0
>>

