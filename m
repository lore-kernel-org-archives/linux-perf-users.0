Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919972;
	b=kRDPpukSe74XAQmUYbGBxRnzbGzfstLVSfn82JJ1YmQGUfqMiupl/rbjWHfj7C7Hv5+Y
	 fy3C7FkSv92e/HvMQx+h56moRdgoBJRSKvMIYfb0CVP3cSAiWw/ZaNffUVJen5+u0HDZT
	 PGY2FqWozJ+PX1kN45/8aY3VRyouMKPkxxe4VJQ9qdQ+5vzho7bl+Jr+a1b58+XELdy6A
	 5IJCBSyZFmEmzp24oyazj7O6X+/OVa+OqOSBwwRaPU9GOYKPRvn6fpOV5Qvfh/WD0uVg/
	 FHpX07NwRHgStZjbzJsDRAoovQYtGPfuJer7/MYJtcd1wa+URlyasSW5kpR1mcowkOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=8Ahjm7SHnfvoPkYmMKYUTupaALddx1Zwhpfy8S6TUO0=;
	b=18FZqC+8zcg6aHrM6EqprVnGhMS6i4BdgdCqJNlkSFdMFe5X/UeA1dBwlCnTUVwF5MJD
	 G7nbqtz69zopGaOnqQZ3YPyWCaf/O0L5iOrzA0xCrjf84LlvldaN10Wza1giyngqXozYU
	 z97Q8E/Fuxx0rlMWnUNWwUGVQNbWwRTyrIeV0T1x827AHYeuvwMSRsMyvuSaZ/fIyiBCv
	 Vu8gdNJ6EGftwmZsmLXuiSKRa8vOggRZahHaZTJaRYy0xAigwVP7yHuUCQ6LQgvMkuP1o
	 c9u30Cv3PjUIUn1PkCD7bK0piJ7by0ykLshia4lEg1JHmwRqXJYgw6iJWaRSmwlivjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BkYyPopY;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD3D60A261E
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD3D60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BkYyPopY
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1396002f8f.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919971; x=1797524771; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Ahjm7SHnfvoPkYmMKYUTupaALddx1Zwhpfy8S6TUO0=;
        b=BkYyPopY8xwRAw4N5ph9fMjoxjKqAlYd/ZHGAcSMjbOGeSr2yRm/8r2fS8akuYKnaV
         TAz1RR1EGHwEeZZb+D9yqSDLK9Kx/u+jR62DSKEHsGXKfWo1908VZaIrVtDo/QvTVecH
         OCxDfhuaQLnCvX0NEXxk0A1vucNL3djXZH4ashYZ0OCrKcqCIx0gG9H2F195r8ykmNaX
         Ed10rd7zrZCCD6Y14sbGSwqUCgA/3ESpb1jFEzFrOC495ytRWYOVO9TWOyWcBTOMBC3S
         sPfA7EespvBkaxvAe8/o0j+NECqKpoyQw/HiJiau4kipTZ8MWIe6GYd896ml/qj+jjM3
         jt4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919971; x=1797524771;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Ahjm7SHnfvoPkYmMKYUTupaALddx1Zwhpfy8S6TUO0=;
        b=b2UlHBFVugy/gTeNzDuHz19wOlVvFQAc5OIROJW6i0vNlh6oNUHvkIgnI8lMpzx2VW
         P+9wC4uR9CtotgwhArHT/qqzA/mxQxfOUc8Y8rHF7nPzHFZllqTbqdYfYHHJx5Eqzum+
         4Bfevtfg2AD/rj5mdmepIvjGoinJTyDysh2hdU/j03byuLzosl03ZXItUq3AW+n994FQ
         A0GJo54ErDQnCAT3mfrq+koJ+24yhTMrwLYr19fXpqRv605SRdO2Vleacv3rbZcvjr0P
         SaYK9HZ1bIQoThzNwI54JyazhwW0Nul6K9dD41g16dTe9Hw8o71qhTch5/VWCZrQ+212
         G/Bg==
X-Gm-Message-State: AB4q+uGSkEnpRStCRWDg5dQDniF2pXGmQWmYxZrPDuGbkgt4xWI3coiT
	i4z+SLi8E9DySGWHfk2xZEbbD0kMXyzpDzFGwTeR/+KJxzAyn54w6Db1tODa0nDFwosRzqIBfhW
	R6VbOg6Q=
X-Gm-Gg: AZFdTZdUqx5XPfylRKHLSQOZSxMUJCibyG2rkcjW8L9nY3NCVB7kbJMJrAA9YNk3sUN
	GXy4quHqjpCLYE354JQJmADHV482KLx3xEoij8SdpPT/FKcHNGrx/eIX+QrwsXMLlNehMyH0XPD
	B1vOp9LfKdiVqwLT6n9QQorl/2wbsX4xjpbVyy2lQCM9gygGPJoSN7cUYVYwkHQTC1DbLgbFYss
	TOQyNLWToxYeOghmaOqns7jWzwYntzo1BS/HtXw5FTZ3tLDa/1d7zSJBbNiccmWGNilpGoqfHgB
	FfWc/k/lE2SmMThIuuWZd/hbjdoohVmn3bsma14yHkcT3O9uB8KiJ798GyxPf1Mfqxq2fiA6z7l
	E4FaHY3YgkRiXrvtCFtxp5+KO2TGHD8okLKMxYZCbmR1h4xFLHlmcetTWc79K9vR9+k1/kvbYZm
	EJL2Rgepmd3++hicGKTi+xxSiFuhzSZQqp4Fnm8hr4aI0QqDXjzQC4dsQqgenofIABWWdJdBpOs
	HxjfVPGFW3Inm7FeLfgWUBgwm0rXNXBSsnR60X/sJPSPGGXZvLc3rxIomePVp/4NyTiUa/KHvWz
	FJsz+JloH93ArsCgSbXC08/R8d4hlr0H
X-Received: by 2002:a05:6000:184d:b0:4e2:157d:9ec with SMTP id ffacd0b85a97d-4e2157d0c72mr4593796f8f.43.1796919970654;
        Thu, 10 Dec 2026 08:26:10 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:10 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:33 +0000
Subject: [PATCH v2 13/35] perf cs-etm: Track sched out events
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-james-coresight-jit-v2-13-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

The sched in event might be dropped due to a full ringbuffer, so the
sched out event is still useful information if that thread is going to
be seen again. Call machine__findnew_thread() unconditionally as it's
harmless to do it twice for the same thread.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 016629325b3f..ff6239949066 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3037,16 +3037,6 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
 static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
 					   union perf_event *event)
 {
-	bool out = event->header.misc & PERF_RECORD_MISC_SWITCH_OUT;
-
-	/*
-	 * SWITCH_IN events carry the next process to be switched out while
-	 * SWITCH_OUT events carry the process to be switched in.  As such
-	 * we don't care about IN events.
-	 */
-	if (!out)
-		return 0;
-
 	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
 				     event->context_switch.next_prev_tid);
 }

-- 
2.43.0

