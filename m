Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797780952;
	b=gN7n5it19rm/c5loF2mibk7kHqWPsruvfm8fGyYLJcEzopblTTwL0xV0FuHzGpznxF2w
	 K7MIWMGFS0rCMpwuPmJKwN5Vwp/DCQGiIed57EtDXrU+/ZwrUkU/tp2Gs6gpYM3hR9zAo
	 i+ON6ia9bbSerSfxqEtohqYTTCQ91ty+tHt5FMCQr6n+F9HUFpu4B1HK4GDq2XCuza5jO
	 AcTmCgllUS6f3uOG/LBDT1Se35VkvTSdPFluWi4fwDXHwf/QUojp8hwxoFCR1uANynomH
	 PaRRlmLvSSwsaGwPKKXS/t7xw+MGWV+OtaxCnEwvoKj6E76MB6HmPnEiPWPzuw79zGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3ltNOCJwWpF6CAozGiMftd1sM+LpXevCrSqrNjF65/U=;
	b=RUfzYMY2uTYl7lQJUGALOAbKXoOEs1tWU+SUFFVGHGXa2ISpo140XIIKlvFT0qidq8S4
	 vkLYQ87nWeAh6i27RTzze8K0l5plT81ZA+RXSGjJSJ6DRQakkaoLBUeWGUXsAdUt+LYua
	 rGqt2w+VP+1VMih+ktrwNkLOA5yd/F3T/iXvePV4/Lp/p+QCgFhoqpytzKKGCGfJJDA44
	 Z0TG9KIXrQIJ1/tWnY5YGJV3lkoLhuo+KdbkQn5cIndHKGjqA9X4mmQWOBMaknmGOSXLF
	 aDw/lGx8/0lcc5NNXKAYTl4mWUXHaPRpcJbWu65QYj5dPTwArrtZD+L609as3En1g5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=fail header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AC3606A334
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 15:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AC3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681ea3db2b7so317085d50.3
        for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 07:35:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797780946; cv=none;
        d=google.com; s=arc-20260327;
        b=r3S/aePWEpuQSNfL3TvZuqytAzbbcrUpcCquZJaFDXNTAkYHdtpj3YtlF2d6zgjgW5
         h5ln5CYDDsQl0lwptVOk0cbrPWyid0HmGRgfevlGI+hSL6TnXIl8Y5bel77HTgTm8Dlk
         5HA/fO/Gjy8ESAb7OHBWthP4UFB/pu/lV8Me5vjQsoBxHYDK10TUTmHlTKLjXINIK7ZJ
         p09B31jgl3OovHUSvT7qTykyQJEWLUuNUt7lvgc37zDntgu+256xcRi1jaDbEDFVWZV3
         SXKCMwYM5PX0EJSQbFormkPrkWdmeD03qVXF5zww5roJbjWofLusYRFuR6WszadZVe6i
         dSpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3ltNOCJwWpF6CAozGiMftd1sM+LpXevCrSqrNjF65/U=;
        fh=MsXmZkv9VLEBkcqWiE9lr+bqg1DdlJcF9bLZ55XRW0w=;
        b=QTOpcTiXfxsPpDHNSSzlfAYQwVfK3UEbARlLhtdbLBSX4aboA5KubvbhaCE97oKr+w
         lc3xXUjINJBCs/Biy0EvpyJHDO4lkn2kIf4iI0ggaObgPZHqX3nSbiR1lpEaRlTny9rq
         th1ziHO4qu9WqodGO1PbtplZ1XOjZa82u36NCrUgf95zf0H+U13UR8Arq51Sb5fYYffm
         u3RYOoYtiAo7aKZ5omo7MggH9wTBMjsYa3LXBWBf3+/FvFtDcscva793Zo3jli3xE9Eh
         1JUCcQNmsbLRRfMNZmBofSUKKqUqk3FvDZtBk1PIiyTTDeK5vpoMzqHmyteyHeqAFPVV
         l0lw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1797780946; x=1798385746; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ltNOCJwWpF6CAozGiMftd1sM+LpXevCrSqrNjF65/U=;
        b=m/KpwlgxG4nYiBxMXtLPYxlJTKnj+PLhpgLp0VjuJpOe66WUeUruN9Rgb82dJtY0jz
         kt0MICw43PWaYoUsgQI1hrLjvyzSS/yvKuFRCzRh5cY9vNMgKRiEHrdkgsFdUY/zTct7
         kpuxGnSFJRCIim4pPTc9bim16QknHixzBljkM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797780946; x=1798385746;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3ltNOCJwWpF6CAozGiMftd1sM+LpXevCrSqrNjF65/U=;
        b=K2UCi4D7mdU7+cVKQk8HvEgo60HPjHYaQ2Dmjkcm+k5VjmpKHHeRv2Y6iKTbeyFdH/
         vWKL7EiR60DiwizCuVcI1vJMxIkVL+OihRl+K+CZ0NCoQOmLfIErOKYHoACygNtiUI75
         l/Vh3ARRFHPtDQMvJUEoEpkrlmvyTlGxLwAmrORUrYq66u8Ex9Lh0SNI4nAtk4YsWwez
         w2w4jsHWBKtGZaM1YK89H1cMtZBX5jvejC4PFMsj5atBEakl+YdnMmNT33NFfplqfV18
         02cBWUHLcvaK5gWGcX/qM1WkgMnI0gQPmcTdaCTHe8wxSbO4NFutGS/QnFjF+f95MFSa
         yOHA==
X-Forwarded-Encrypted: i=1; AL+hErGENpX9tZhmp5Pet47Q9Xp3yymYMA5BAmXlL+JFJPSQGiWmZycbl+1ldOtbJwTeQ46jLVyw/dYdoPh5oR2HY+dV@vger.kernel.org
X-Gm-Message-State: AB4q+uEGf0c5jh6KY3gRE+9HwzL8ZwCludBggx8jZHH6G1KJncpHVDLO
	blhqROFUI+1imXXgRW2kxC+GpmIK57ndLHH+69WqwDxzQGWwG7AMMKMlRo1a31NIhI77D36u7j/
	ApK43Aic7uyB2FsbWXY7r5mA16VSS+lNpHCbR1ReY1w==
X-Gm-Gg: AZFdTZefjNr7IUK2b1o8EsMwwmLBP7R7OQGWO9yuHYoJTLsilMmcjHCet6qIvX//XaK
	zto9KwCDi6y1f0BEaqnNVRvwGtHmYIYVKAMZUgX11YPs6Pp1rsa6hjH4ypwqYXdN7Ffdey45geu
	zP28Srb4CaZCtK7YULNUcn1AKNwJqY/ETuot1hsc1ouK+3SsY5ASgTtZyYPoYqI4qGjGUgnn3xz
	rgWacUP3jPUjyg0R/i4hUB3rS03ulBhCg3Yz5i2wjsgN5kCTmeJvvZdIxKi148FovzRR2Lb99ZD
	WHwZEd41dGg6IhFU7vPuLv9814UDUprfokf1yahtskGZhqCzEK/OYBefTKIfvoXwVYjVc+8AQs8
	CkJYoUp9AmuDrluGaZrfnSGAeuMFVupyx9PqY99g/9kxDLIM8UbCXoF56FUPxpAjhkCpg931iWd
	v4qs/xlAXySPU2l1M=
X-Received: by 2002:a05:690e:1508:b0:680:9546:b41 with SMTP id
 956f58d0204a3-681d9969cd7mr1001817d50.3.1797780945555; Sun, 20 Dec 2026
 07:35:45 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com> <20261219-perf-data-pprof-v1-3-c5c33b07f64d@uber.com>
In-Reply-To: <20261219-perf-data-pprof-v1-3-c5c33b07f64d@uber.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Sun, 20 Dec 2026 07:35:28 -0800
X-Gm-Features: Aa3M54r9lXQTbWQpSLt352JdS-qnsgEYmYh-sgMS1xm-HI_9H6uTwwvuBSiwyOI
Message-ID: <CA+w=M=SatRQMcV9vD_wtc0vbBWF5uyZwhRe-4rSYX6NpS1BZCA@mail.gmail.com>
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
To: Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Namhyung, Ian,

Before I roll a v2 to address the valid points from Sashiko's review,
I wanted to check in on the overall direction:

  1. Does adding --to-pprof to `perf data convert` make sense for perf?
  2. Are you okay with the small self-contained protobuf3 wire writer
     in util/pprof-proto.{h,c} or you prefer a different approach?

Thanks,
Alireza
