Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743508;
	b=CbUXj4XKlq7WoZYGwYB2Rmq/u5NoggRImqlI1zP0Ckfh7qEkexMYE8sPynco08jb2BX8
	 Udz0Xtgo9AM2szPIw8G8Yth/9AMXG8ekz+n8GS4bFHfbbKyawRCFLrWTZYHUyHGqU7lja
	 v95FBRdUWsFtWXyE1+dYHNfQD2aMk2y1Ji2mXM0p10BhEJQjTx7UTBLGfPmGbRNKLVZDm
	 0p0aziRVPNMec0fPC133Yr7Urbf5JcrJn53ukkZSfxHFh2xGRFbFSw+Gn0PpvI40ijNpb
	 sv/00e2bTTlLpZuiko9A4hVzW12sOHs1TAuOa1UlCW48E31f6+InCCGAVnitEKU55AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lINX+6sWNpWWCjQRMMtbuvv5IyGsVINnEGcsFwwOHYM=;
	b=RgrSAtJUQEARPnMSDRVwpN+8IvuiXnIVlQHd74U3RsouA/Glv4JmSraR3fpeLTdul7WN
	 Bn8A3Wvd38rlbJl+lEB4SPJfqEtzymQfibdffZJwnjXQu+LyFgYjOIAvI5ErUJjUZt68W
	 hVV2Mw//l9NFqp7IJc2Aqs+DBEleiPHp06sR84SJKxEqv3we1nic2mSVDKlSP0nM5S+pd
	 jkp1m0j+oij/0bA4WpO/U4wuDgx083Kt+I29rNnYAm37eJRf+ZWUURsbngqDxN3R7rowm
	 QGP6EW1PPoIo+OuyBbRZPzCfpMpJXUtLK8G1/BdqYpcQzUk/Xe+Etj/l7ytqvzB5DIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b="A4HK/RUl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC62D606A334
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC62D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=A4HK/RUl
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67ea52372f7so965126d50.1
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 07:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743507; cv=none;
        d=google.com; s=arc-20260327;
        b=H01nfXxuamjSG1IMP4r/Szot3veCU3vWj9G4VzPshVf2QkzdkMJh7mfWeN79IYtpJ8
         fV1bd28esT3dFPm4kxjqdlHFLHNoOatEIBfHNJp+L1GmyMPm8O764D8sY19vH6AJFBom
         t8naupOCam/2VhQIWrEZL0NvT4lwf0IKuLzS9UcUNSFXq3Okg78vCN5He5aTwMoUwfGt
         AqnMG1K6z2x5XAh3z26e6VwDm/7vMWEAXPRZefEPlmg9Rme0uT8Hk+qc/UcS4LDeGN8w
         Nsyn2zAuS0/HD6hSfabUf2H5PFZENzsTOUhknx1i365bGVQuo7rRd/x/4KJevLvXoiVD
         gYKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lINX+6sWNpWWCjQRMMtbuvv5IyGsVINnEGcsFwwOHYM=;
        fh=gqpQBgih6I8fPRY77a3DQ+o26GDvB9slBOGCZ81gOzc=;
        b=RCbfhsKXrLUHXXluownMuHFj4Z5nXX5XxZBjDlrv+Bc/fovkTTCZQRX9NPYRmaBMsB
         QJ+F6uEZiW4I4FmRMxTEFuuXxs1vstJmgHPPUeoc4FedBJ4SfZAPpAQlFZP4qxc5cXFE
         jDcsEFToM3sMRJixuvIkh4hcISXkf2luCOCcQU75/bOLjiFJl60YJyKhMjQDJyprsIEm
         6XgCppivsCAomF+TbJ2lvQ0HJLpabiOm+UkXtYydL3enKbtjm+5amh1TliC2ZKtwKixs
         AEnmDE8s/XKmZiV/h/VhvEv5x6WZEwbW62lTnPM/BSCUoJpH7MlhmNv7CouEY9GnxHQQ
         xEuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796743507; x=1797348307; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lINX+6sWNpWWCjQRMMtbuvv5IyGsVINnEGcsFwwOHYM=;
        b=A4HK/RUlv9vaQpvYN12qMw4XotpPik2E0DCwXTlADxCHHmpFgTK/L8F/gvYnEhFI0P
         FHd9yRmh6spnCw+E1dFYZ5HnAYSiKqGAaJs7MSvn2AlvNxue1ot6PThod8ihSVDhmdva
         luHHFXfq+XiKbKWFivWZwEymWqKPapJbEKcGI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743507; x=1797348307;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lINX+6sWNpWWCjQRMMtbuvv5IyGsVINnEGcsFwwOHYM=;
        b=pIwB25oWNv7fCiIaGNfd2B1luYfUPdvs5yd5PUSZpqoINyc9U8HwPkxdtDoC7at92Q
         K43CZPJ9JZEE1mdtVkOABZDT7BC6lmc/NgKPmOGN+gyLmhz1qs8hLKKAdUWWmr+tiDXG
         RvB3bXiD+86Ts8vCl7ky7Oz+4wIibwbjmN2ptBSHCyehbfXFpK4HqGN6vznurywPrQV6
         5AFQSfGkd3N0AnjSBT/f9M7FWOQHFGrWX8+rPdDRbMziHyWBoSgi58SF0YcNMuX6MQf7
         TYVr9wBlC4oJkXFl7rB+RPaghGKH0alMN5tWHqJRa0VyLKaTy/0VOBl8H5HEb3Uyl4T5
         dD3w==
X-Forwarded-Encrypted: i=1; AL+hErFSasjIg8bzlruw67Wkfp7T5UvKEIoCBkRA7KHczyct49iArdgI3qkDwD6UiCbJ9/lch4qTAkLyJoc6uj7wLS9d@vger.kernel.org
X-Gm-Message-State: AB4q+uGcDCCue6s/BIi85DZNAyeuvjU4F850KDRq+Yt43FDFA6aJd1iX
	kl+I8Yc+02WQIg+WqV+uuY5C3Tzb7KZkj3d+Vru1cVbGyJ6CqOmfhKddgWHar3Cf7dJraf2BVNZ
	paTg3cS7POqFa/F7HKI9KbvIb1W1gg+eKFnY3rbzrkQ==
X-Gm-Gg: AZFdTZc6GccsY04czB9FkUpNNTIl7aoNyXwuoqOmBbD9SiKBMksytlncAuMKaFp9ihA
	n9/UyKVbqqJBI0yZIPR0mzo5stxuoCVCbWLQtfq4PGWdASh5dMyGUnDHTw2AYG/d+s7R8ZnuZg8
	5XzwwsKyMDOc1ICgss8br3EUh3xjPchTaLWR8gwSiPjyrZWR7BB1f+O6Nkh+YwUxaiN4SskhsLr
	u2GDE+l8kruf/3NfVEKSdTFeDBJnZ1wb7Zia5TOC3KHu2zag9Gd1hnlPtmaFELUu1LWgeTi4M6/
	Cls57Ef1L2A6TQ7rorBppN7YtD9LeWj/Ra9maIVtuABRQLJfRpNwRGpBwqqYKGrYuIOppTZdaBA
	N8A0p6akRhh0p0nk+IEfhOLZ8k4XGceufzyRzNEuliw8bfh9Ju615UF8d2dnQTcdFMPQk7HEleo
	jFCmUp4K6oCdVikan2
X-Received: by 2002:a05:690e:12c9:b0:67d:b155:883d with SMTP id
 956f58d0204a3-680182f3090mr1645662d50.16.1796743506252; Tue, 08 Dec 2026
 07:25:06 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-3-irogers@google.com>
In-Reply-To: <20261206190053.3584-3-irogers@google.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Tue, 8 Dec 2026 07:24:49 -0800
X-Gm-Features: Aa3M54osU8ACVPuLwdYnoY8bzqejxuqZMezDk3h3VvhSTRk3giDbYoVul68MRYE
Message-ID: <CA+w=M=RNyYQG3R=e4unJZJov3EszA1f2GDNJvk9D8zhXj3ifCQ@mail.gmail.com>
Subject: Re: [PATCH v12 02/12] perf callchain: Use deterministic DSO
 comparison in match_chain_dso_addresses()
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
> 2. When two sibling branches in a callchain have equal cumulative hits
>    and belong to different DSOs, rb_insert_callchain() preserves
>    rb_root_in order, making perf report --children output depend on
>    allocator heap order (which can differ across runs or between eager
>    and lazy symbol loading).

Thanks, this also makes the eager vs lazy --children comparison in
lazy_load_symbols.sh deterministic. I haven't seen it fail there, but
it could have.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
