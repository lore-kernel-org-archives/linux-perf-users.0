Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507186;
	b=HA1zWfUEqJkJF39GzBHLdPGY0WxpRBAl9p5tbu4t/pSa5Ydun7AxOJLAV+ZefnAn/drg
	 WhPqZiLWFZzqWItzSgdZrLZiF+FojNN81pzgCQfjb0M+Y0P/BoLqP9vz8IZdXXdhthzlF
	 Qj1fxqhBA9hRi9NCXZtoDkY9vL+M0rmgmZgkZC0Jt39fxPCkKgtR8VIzaVyu1gkRn6Muf
	 YsI7kAVZ9Fmgw/ut/9kcgdUgwxFs7NvyoU3pO/VL/RiZGoNxeObANxkX34RE7CwbI818O
	 B1cHNiL9SucEJsG/rVqZtd9tDRSu70EMp5yHJDr+G3vIwAHCaQz1rCzDoZLxYOzrNTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rKxfKTLb/HPvXdoTyH6KqWtJaj2Pl4yN31f9lZYoFFg=;
	b=vCdJ04WTc3a3rd7rPbHUhihBRueuaqWEZIroH8KVbZqeSRislyLJedeSO7kvmmr1iTKl
	 kj0ywvcXEBYziJLez6JRYMAyHQRVTMSgXTxbDIaQTqRiYnhg1MINPigS+IBJxGZxEz21T
	 sH4yXn6uyXGhc/1Hy95qQRZS+B/xepRWH1IJW9nCvC0udUA4No/RFWnNKYnnj0xyzoInC
	 1kf7GzOPSqEgAIYqwRhmK/1/sxnCmwotV67uuk5dq9NWKuX8KWQ/gdC8a9gzkCk7HG4vH
	 07cKndNjqb+7en/bShZsZVmNfmJsa/w+WofeZNtAzbbSlRdAN7pFxhEfdDd8aWydqVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ8FDlln;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F358D606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 01:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F358D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ8FDlln
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso11430386c88.0
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 17:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507184; x=1799111984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rKxfKTLb/HPvXdoTyH6KqWtJaj2Pl4yN31f9lZYoFFg=;
        b=CJ8FDllnIAfKWNXQCp0tVpVqcxSgp3BZTBQMdTwxYIT4+qwnOT+g6XzMptZbw/Lqit
         JZyDE98phwGRcZDTwVY+88pI5LTm4dCXuoywWCa1LIGy7B/ca99CuFZEEIvKZCgCuBSq
         +QvV2oWSbVjXC5b1cPeU/67KgUZD+Qs051ZZOW/nwtH8lEdmUqhUzOIlUiXRjMDa5i+m
         gXqLqN/bai6S7htj1F8wGKPz6iACXXBZzp+XNKsau4ALzUJ6bxVLzEa0IVDQqlbjxHT+
         K+DCfwN45/0OmFgO6G86CBEQU3aEnTPBb7z1yZu7v1SmeKgICA0jQOMoXosXiXzsZ6Q2
         Ypqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507184; x=1799111984;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKxfKTLb/HPvXdoTyH6KqWtJaj2Pl4yN31f9lZYoFFg=;
        b=rcuZ4lJ0JO5f6Tw1jBlZ+wdu8NcSYjxJRA9hMPtHN/3poTkDXHQde86ezeSDHXhARZ
         BNkCXlZvQnB571VaA5ALZdeAyl77bRE0eWuD+gSGgYhkIUV5Ju7nuArSs7cv3soUPct4
         UEl+P561Dr4lrCqDhtmYKSp+OidK5BdNDtsv0GIH8lbw1odtVlMU6zzKT/VtIIQSljjl
         bbo80wmWH3sLchvjTR1Kw5LC3/6w5YubQmXrH4fDhPedyaa3B17jSDb+nJqZSmmyJeX7
         rdOkU3Ny26R0gGragGppyAx5e5suSxVON3zUI/xDn39+GVHtNMGW1hrEffVIVLXuLRBF
         JuXA==
X-Forwarded-Encrypted: i=1; AL+hErHUCGq3tNvYuIEB7jFfRXzBwJ6suLF9YxOSYWg7f8B+74LTFcPtTnPauSEUg6rnYnZUhCd2KOpQ8Y0k5HsvF+s1@vger.kernel.org
X-Gm-Message-State: AB4q+uFVf+3uUMxHaoDw3RAYEAIR7KlzFDSAVvEvemojyY3otEMtot6Z
	XA3xjZEzKF9URtd64yvtEqhJhUZ8XB8RUsOsF3fRKNydsNau6+aRc2KG
X-Gm-Gg: AZFdTZeYLkduAcBfOH2fcWuTvaKnzIkYmMIqBFKZO9zWW75PCOj8nLItaDBpzrxWh5i
	6PufJ5xfhgI1F4G/zh3M5z0DaWsydBJs4pVNLBIKZbnGrayMKLPcFNbgiZHRRhj9afQ+3reK3cr
	S5EJ3/8ciRBm3tJe2gOWkmxG7CvHk7OucHDh/7aGMj6EoTr+7j0cCxRopUAJCfpKzGGYqUAepoF
	iHe9KckNhkU+DLILFIe13v5dY/lKlGbADjYIPtnP5jl8nrlInurXo+vsCa1UJ8yeLZNQBtZLrZF
	LUekCD0axAr6p90122/qU9VqmlcGUsqaGdxwIBfp/R+k/J0l5GGbRPvCVeXlX9kdFvEVVqz7cSq
	fs/Beoqql/PkvPrq2f7R2s2oeUzBli6q+wEDVZHa32fjC0B5f1Te9Xkx/33a10jCslwVAQhU7tC
	EkG1lPPIV/Yju1NNFrY28A5z1rU0uH+SG6mMiBgy8Oav+YRuDWU6+S5x4/w9EBjfG0FHSnLP45W
	2O3Kx9W6BWUUT263iWiTpp4FONXs8UjobrY7kyjCiRN9q3jyijy7fKj9ULBPxqJdLO+LxmPV1gx
	TfEhw+mVzc1n3/FoILqLjh3qRusIrI3sUInPi0ozut5zYyf3ae7oMl21fDMejYzvaG+uBUARsbI
	wUfATNDD6I88O
X-Received: by 2002:a05:701a:814d:10b0:1b6:2b65:a574 with SMTP id a92af1059eb24-1c9b7bc8367mr21791593c88.19.1798507183822;
        Mon, 28 Dec 2026 17:19:43 -0800 (PST)
Received: from ehlo.thunderbird.net ([2804:2bf0:60e7:ae00:bb70:e651:6570:98f5])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm90678335c88.0.2026.12.28.17.19.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 17:19:43 -0800 (PST)
Date: Mon, 28 Dec 2026 22:19:36 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Lalit Maganti <lalitmaganti@gmail.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
CC: Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
User-Agent: Thunderbird for Android
In-Reply-To: <20261228232159.4725-1-lalitmaganti@gmail.com>
References: <98100168-9756-48F0-B5FD-3138FF852AE0@gmail.com> <20261228232159.4725-1-lalitmaganti@gmail.com>
Message-ID: <9AB7594E-E96F-408B-856D-75D6570909DD@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



On December 28, 2026 8:21:59 PM GMT-03:00, Lalit Maganti <lalitmaganti@gma=
il=2Ecom> wrote:
>On Mon, Dec 28, 2026 at 06:50:02PM -0300, Arnaldo Melo wrote:
>> I'll post a series for generating Firefox profiler from perf data as
>> well, planning to then move to perfetto output from perf data as well,
>> not using perf script=2E
>
>Thanks Namhyung and Arnaldo for looping me in!
>
>Sharing the protobuf encoder within perf sounds great=2E Perfetto only
>needs varints and length-delimited fields, so a small generic writer
>would work for both=2E
>
>On moving the Perfetto exporter to perf data convert, I'm generally in
>favor, but I do have some reservations=2E
>
>Mainly, this comes down to perf script having a lot of shared
>infrastructure for filtering samples, setting up callchains and so on,
>while perf data convert only has the bare essentials, with each
>converter setting up its own session=2E
>
>Specifically, I see the following missing from perf data convert:
>
> - DWARF callchains: perf script sets up callchain unwinding for each
>   event, which each converter has to do itself today=2E The JSON
>   converter, for example, writes empty callchains for DWARF
>   recordings=2E
> - Inlined frames: perf script shows inlined functions as their own
>   frames by default, while the JSON converter never shows them=2E
> - Symbols: options to point perf at the right kernel image, kallsyms
>   and binaries, or to limit the callchain depth=2E
> - Filtering: limiting the output to some cpus, processes, threads,
>   commands, DSOs or symbols=2E
>
>The first two in particular are very important to me=2E
>
>Is the plan to port all of these over as well? Ideally they would live
>in perf data convert itself, so that every converter gets them and
>matches perf script=2E
>
>The other nice thing perf script perfetto does is open the trace in the
>Perfetto UI automatically: it serves the trace on 127=2E0=2E0=2E1:9001, w=
here
>the UI fetches it from=2E This is really nice for quick iteration, and it
>would be a shame to lose it=2E

I don't remember right now is this was implemented in the support we have,=
 implemented with perf script, for generating Firefox profiler output, I re=
call we discussed this as being interesting to have, to streamline the conv=
ersion + visualization=2E=20

My interest in this is more recent and from a blog post about off-CPU prof=
iling, so I did some experimentation, there are even several fixes to send =
separately, it's here:

https://git=2Ekernel=2Eorg/pub/scm/linux/kernel/git/acme/linux=2Egit/log/?=
h=3Dperf/offcpu-firefox

I'll try to resume work on it to submit in a more formal way=2E

- Arnaldo

>
>Would we want to support this in perf data convert as well, or keep a
>thin perf script on top which does this?
>
>I'd love for us to align on these points before considering this
>different approach=2E
>
>Thanks,
>Lalit

- Arnaldo 
