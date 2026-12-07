Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682005;
	b=AIPVIXETslXe1ZFyjYSq0P7Vmvfs25N0fdc+LusmDaFWvWiiFuXhD2HaTQY2slkTFwho
	 FYKLAQTxDO57pYy/zA3JfrsYDuxfgCh753fj/NO12iSMiwzjS4nQ4debuvIPUV3PQeWVM
	 GLLJu/RThFdKl86K0zVyfY3aVxs+pMN+H0s9MIOZ3o68G7bE+MG1tlBlaeTe/wzdJBL2C
	 lSlM4Jx0zIlS7FibEVJjiQM1jRBeFDd3hDbcbtivT6R6hy09io/eJiaCuFhc9b2xcWc3y
	 bTVFZw5h4MCc88EyxLYy1vY8/4XayDIJJ+Od2iutHkFIlgP/nmJhPRhnFmpqQongq2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hZma6DOxolq+aP1v29qSysMUM0D1vQMiO61BFuVAnGk=;
	b=xz3pgaFcrVsplqH0YvaRnBiCdQgO1XUN9icbOsXZIz5eam9FQBB7iOuchaMpzqT2Kshj
	 sGdu6FU5Hu7M+hPUypSMWBbM+A437FAN+yDjYAjnkDHPmvH2gVu8dHdcso4UTxZPd/439
	 w2uzdSDocfWscyyioUvBsWkDa8cZm+6j765OU9/hVEh0lN8tiokbmOz+3rUOiscTvc03S
	 7/Cpao29l9nKxCQpQUoz1FIr+oEzspNctfUeXhgpEyisp5t7aZ6Tix+6+THve5AvzJNmy
	 TAZCLSfy28O7RPFR7riT/PqaS3lfxRdkzCjju4W7G11niVa3/JkNtnm/Osdlwx1UlPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=WWDDfisT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0447606A32F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 22:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0447606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=WWDDfisT
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db35e7953so3497133d50.0
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 14:20:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796682004; cv=none;
        d=google.com; s=arc-20260327;
        b=XdVaKRQrbm2oqMyc2Dhl/sBJyiXCwtErE4Hj/LFvBvJ+1+bAyNxkg9lNaWfBgW4Gct
         EmmkdqA/YaFlH99ONOopwUSFaGyR+Q9wTrGZ4gIY1kynDheI2B2ork3r8RACx4054EnA
         k+IxVer5HKzOlkw4/odaWYNh6FiDU99R+FqQtIZsJ0nKL3hqCN0zoFJ7087QyAeu7E0P
         f5mc8IzVsnjBzQm2FqlNExmGRjEwKCM8zSBlOyZLyw7sUhG+df6pKx1NOvuhqSY1QRIl
         rG4sbyyo8jSEv6bSg3V4ItZXCn4uPWr6Z3VlViRlpa3cuYpN4/9ZKcEYNQvxZVX7cWlO
         IxTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hZma6DOxolq+aP1v29qSysMUM0D1vQMiO61BFuVAnGk=;
        fh=O2u90SVGA2/Ffu6nQwWR80WSxF5LMzSr0YjdD/xCMbA=;
        b=R4zaO2oVqmQUfSEsd9oLamem4aDzkQ+Sy/i59xr4eY3HPOKkQ4RfYcSDxELBwQGhWp
         U6ciSTfj3QBqOYu5PEwchHHUY6zvEG+8lC8hNKFZPCAaIpXgXO+7OA5dUDMnesWd0HTa
         NkTSrJXkTCyQDcb4CL1MUcXYRRkHhfMzCVOg/BURxu5ToPbAq8gut7mANTpswmH0DUFw
         2o6+kstITp6MFwmpP4MGvoKs0X0ALR/OtMqy+b6DbhOc57sS8jOWQJWK85Gp7kPLe8ss
         ho77LMKlkmb7Uo+Lp1Flsf8/POD7duJMOUJggKmRSKce+XzX3vRxt0AL2wAJHPJZnJaG
         coDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796682004; x=1797286804; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hZma6DOxolq+aP1v29qSysMUM0D1vQMiO61BFuVAnGk=;
        b=WWDDfisT+ZYNF/qWZzTNXmzkPflsUQRZsHlZVOguijnimKO8RxN6iqdvdADWmUh5qI
         TB8XBibam5ryt2T7PpgJqor0JK8rjeSRC22ZG8C0vBd1rTZhUPELJA2ebzOEc2WLWJZy
         HfEoI1SVr8yVVEzz5WpbTsRptKD1ZSG6RL42Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682004; x=1797286804;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hZma6DOxolq+aP1v29qSysMUM0D1vQMiO61BFuVAnGk=;
        b=lTGl9K6op5b8FkgSuZhJfhQN77tHGhHupo9dUgi/m2L3bhvQl59uLNvhS/3Uz7Lzg6
         4pUhQKXyNgVinauTLHY714KzoEVGIggtwjQUsszi+5iqZhLcRVr9rfgJnJYb+HaUz1m8
         CldzhefYFBUueoLOq0QzJ8Pw6S74OX+guLPLwcki4hbw808Rae93ZoaY9yIeKS2muuxA
         NQyTcyvsh/jqOfM5RM7/gpHG/zfIS5a7rftyWP4p1pc3CZHeyRW4UyxFu2A33TV9vcsF
         DWbDnjFSaJT1iLrZug5xkY+wW9kSPerb+05ggYAoyPLIt+kOzCEjRuJcOTfoK6vAeWMN
         e1ig==
X-Forwarded-Encrypted: i=1; AL+hErE0xCqXJaGSSv3KiLizG76C5Pm3TabXdIMrfumpHvKia658SzJgd7d5UdlNfaGgp8V4cFzq91c+qc+RZvMD8wZZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGjW+FrRqAhByXCI8GVo1Nvb5oYt9I72pVbXPw3YmNq/1N/jXSf
	RbogPL65cZnnHF/U5GmdmFQry8K0SBbyP+eBUGaN5UOMCnbGTvrt54YwPXoNBFpCwy3i87rTY+V
	uo/TKlqqCizsZbnEIyh3iyTBwz1nE09Hjfk8p2J8YUQ==
X-Gm-Gg: AZFdTZc2Xl4DZD6Jomn0t5iMw3HCXjWzLHMZmMDOpUnTRzNBELZPn1hJbY+dyj6h51v
	euic8HIKadO+/EFXYfmbojd1dCDGsbxkcm9diiP5mtjb6SHoBCw1/Xq8Dlvzx/bpo1BQC+4V4Ud
	8nvSgWmCCrRjSjIaMstwsKK4UgNVETY8ednhhyMUOfNBNh62EVuE7ozcMFvwtyzqo2a9rtoK4Fe
	EIUtIELN6RTnmREPLl1f8IRTYhLZTnAPIXY6oQMqwjI972Y3vP4aALLizSTMJ1kBv/FQA2Zhq1Q
	ae8XJPIjfw4fpQTxalKQUPQYPmqnBktiqaDgV4wTBwWAvhKXrrq4hXcyY+RdhTn3cT4AY25wWJm
	nThuZVD4+h+ElHFhnL1udmaFYghgNkYJFiJrzW0Y6wLb7XJoYM189eZsf2pLNiquhznWfomc=
X-Received: by 2002:a05:690e:441c:b0:67d:c14c:9f9a with SMTP id
 956f58d0204a3-67f6ec9fc00mr2437966d50.48.1796682003393; Mon, 07 Dec 2026
 14:20:03 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-13-irogers@google.com>
In-Reply-To: <20261206190053.3584-13-irogers@google.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Mon, 7 Dec 2026 14:19:46 -0800
X-Gm-Features: Aa3M54p_sF_7f13KXoe-gS_UwHp09gBpFfKPhnhuGIjeHqR6Xal_SqoK6t2Uc-s
Message-ID: <CA+w=M=QRdN6N89c0KxLrwPe-L4E9HXjtK5ayiG=hf0Qt0VQVuA@mail.gmail.com>
Subject: Re: [PATCH v12 12/12] perf symbol: Enable lazy symbol loading by default
To: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ian

On Sun, Dec 6, 2026 at 11:00 AM Ian Rogers wrote:
> Default symbol_conf.lazy_load_symbols to true so perf avoids eagerly
> reading and demangling every userspace ELF symbol name when samples only
> reference a fraction of a binary's symbols. Users can restore eager
> loading with --no-lazy-load-symbols.

Thanks for pushing this forward. I agree lazy loading should become the
default eventually, but I'd recommend keeping eager as the default for
a while and leaving this patch out for now.

My main worry is use cases we don't know about. symbol_conf is shared,
so this changes every tool that loads userspace ELF symbols, not only
report, script and top. Only those three (and perf bench symbols) have
--no-lazy-load-symbols, and there is no perfconfig option for the
others. Many of these uses are not memory sensitive, so they would take
the risk for no gain.

One example: perf probe -x <perf binary> --funcs
--filter '*' (about 59k symbols) gives the same output, but makes
57,152 pread() calls instead of 2 and takes 0.18 s instead of 0.11 s.
Each name is read with its own pread(), so the cost grows with the
number of symbols.

Users who need the memory savings in report, script and top can already
pass --lazy-load-symbols. Once we at Uber have results from wider use,
I'm happy to send the patch that flips the default, or to review yours.

Thanks,
Alireza
