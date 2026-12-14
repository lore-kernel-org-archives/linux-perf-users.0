Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281527;
	b=Sl57geTJaHkhtyrSVunGuxir3gbM42lhVgDb3Wh2VByDTAKNbGjJkvR3q+jsmu5wrs27
	 VEwplwFS+8drSC7zmaUn8aJn+08aXiE+NGN22wZstIGkTAg/tF3+jPcpXE4ECJ8F6HOoa
	 GJl/qY8snLksE7XxuZ2yEyYijauDQIJfOvwE7y57oijiKht6kazR7H9W7gFdwg/7s+uSE
	 xC0qBQuxKEyPqt59hBHkp3Nbup2ogqnfh0fbHF2V8FiKYH1596xhYIZafbAEpxtzWKlNN
	 8w9wnL9raZ751/bAtqz95e0Xw+HtRtzE4M5xB6kN5aEZgN7zsr2YZDHyPhEG0kTi7MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rmkBp0z1bXy0wXeDe8jM4roWPFf7S5JLSbAyrL6a2Fg=;
	b=z/0qvoCJ5JNO4R4upst/9jgxdT1seHhmsTMZ3ixV53naTbVv1HAmahR4185TfK5pxMQ9
	 ecuMMITzeJaOqSsfLnZspR3F0za5JNeSifh0+wcSyB49+8wD08HKjj0GsGcquOlMC56ge
	 yqQGFUm4Yh58FKzgxHBnHn6Cr6vj2LeFGoGIRaQRPNKyetN8q22zeNJrpouIQspB0U4z9
	 bPKDfwssAQDo1EMk8z6M7+dHx/S+JAz+lbT1XoU6NHvmB/9BVlC9AeA6Ix8qTbK/LSCdJ
	 a/Zl3eupShD4VohRGqAqQTnHNyR+bM3egm4gGGMnw5/xeqfgbVsv9Dv+SHFaiBs2PHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Helt1ETY;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9770A606A321
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 20:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9770A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Helt1ETY
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so451045e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 12:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281525; x=1797886325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rmkBp0z1bXy0wXeDe8jM4roWPFf7S5JLSbAyrL6a2Fg=;
        b=Helt1ETY/SVg6jPc32yuWWdibP72YArzBjW1ULBXbmKd9cuczfWkBJzY7s1KxQQZ5p
         hw6NRR2FEucDPiPNjbxABRN/bbnJC+WbAKVHzp6T8tnypB2TSARiT2sX8nsn4aamf9sf
         XDKATRqXhEsHiED/S+ymYcpA3JbbD1WVXoRN455Z9OW6dU5Zr7iO1VQZrA7QcBPDt4Z7
         zBbJN86psuNaoXMiozwTyXLGv8RNrVw453+aylh62N21/UCyOkwSQknG2soRSIdksh4u
         XTYnqacFCt3NbpeqSU+edK9VU7Gyj/pH9a1sPWSIk+Dgpe8DKZ5IE/F/dQV6SCZ4n8YI
         +Kpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281525; x=1797886325;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmkBp0z1bXy0wXeDe8jM4roWPFf7S5JLSbAyrL6a2Fg=;
        b=GAbGGToCUX5X24v2ZLPgcn8M8udzETMeaYVKkpKGNOQoLKotJd32+c+X3QifMaJ0zU
         3imkl1PhdjzNIYiG3iuMxp/aEI/0ioO6Hk9Z6nELPIzVeq/mXpcknv70LmrpVBVsEwdj
         cM7ThZFCS08tE1euH6ukXlmrFDKs89csQ52d1PGJOEv6lrhTGF+UDKjeAKdZL1mHrfis
         SvUn1YuHAlwUzHbQoJAhEVCxLKkEXKcVLlDYT5U67gzrgBnY3soJcJgX45ptNk6K5BXW
         FjlvQpocuOvVjeYIX1h8y75A4q54gGO28iAv0tLFCJ+ftWaldG4kEU8pvbE574jZ3EWv
         rdqw==
X-Forwarded-Encrypted: i=1; AL+hErEw+rj9lXtttwnz94ISwOA8AI3bvob/m6dHyeVWXdzwm3SQ4E+Aoj3d2PfqCOyb5TgoN83TI5b28gC6El2xjXle@vger.kernel.org
X-Gm-Message-State: APuU4Z/WfdSIixE9Sdll3jtiJNPW2hSm05xI726uD2hShSdKm12JMfO4
	gqiIitVcVPev61ugotn/EWUOLWfgFAj2GgqQBCY1kOnlP8w+jAACyeei
X-Gm-Gg: AZFdTZdgvLe4cbbHfUoIXXkrM5ZvlvPN+L86r8SMku9OJ2K+41C6L65D27rkSXemj/R
	juGR4Hr2ol2tFKVXM3xc6grKzF4f/TVuQgTGdvKIZSoUpHiiYzGJOeu+VP1CaEzyK0zFFZE1Ys+
	OeHafBEjcam7N4QjNU2UHJmnt12MSVC6c/GoPLVOd4LmBYXDpfVnng34bRwNMc2Mqmv0M0dxZmW
	G0CakHflBZFpcuby4LPk2BsdFfyM1BR+8p1XslRMTuJQHSGOmFtzrBbmwGtQhPkE4q5mjXDfL2m
	wJvm2A+hTvNZmRowGpq0nm4uUXPvV8cL0iM3qc5zrD6Aspa53EyvgX+fPRAMAlxAAf9q25Sudh1
	FEkqb5S2dOSvCaofwXR1ToswthTHEvuTT9P/bvU165R9McJBIUf00C8vSFzzMBwdt+BgAoBdBcY
	SzeYiIg/CBEM/riuGp4HRUNELRwjxb6hNmTewRXA42kaWvYdFQf2iZuZi47g5f/020zcjooiIws
	c42T5QWoZH8tbkrxwQp0U/lI/EXMEzKvjN7a3c0vLqE2RPvr+GwFFNOUtbROA8ufqqyFFMY/7Wr
	mcnsOqCyMF+YurfNFQ0zGL9RdxX0XTMPqBQLYlkhVpGjv+G+47c9cfSVKlNcBAuipto=
X-Received: by 2002:a05:600c:3e0d:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bc34d6468amr157131905e9.25.1797281524613;
        Mon, 14 Dec 2026 12:52:04 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1817sm17608125e9.9.2026.12.14.12.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:52:04 -0800 (PST)
Date: Mon, 14 Dec 2026 20:52:03 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Hans Lin <tsehanlin@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim
 <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
 <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
 <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
Message-ID: <20261214205203.5c6a6896@pumpkin>
In-Reply-To: <CACwAPhOpE=xRA_jQqyECDgRmvh1gPLJJRA18+szq8DA4MsKL_A@mail.gmail.com>
References: <20261211035632.2181390-1-tsehanlin@google.com>
	<20261211035632.2181390-2-tsehanlin@google.com>
	<20261211170344.192f0297@pumpkin>
	<CACwAPhOpE=xRA_jQqyECDgRmvh1gPLJJRA18+szq8DA4MsKL_A@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 21:55:05 -0500
Hans Lin <tsehanlin@google.com> wrote:

> On Fri, 11 Dec 2026 17:03:44 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > >  	if (watermark)
> > > -		rb->watermark = min(max_size, watermark);
> > > +		rb->watermark = min3(max_size, watermark,
> > > +				     (unsigned long)LONG_MAX);  
> >
> > I don't think you need the cast.  
> 
> Good catch, thanks. Indeed, min3() already handles the non-negative
> signed constant, so the cast is unnecessary.
> 
> In v2 I will also tighten the upper bound to LONG_MAX / 2 (so strict
> signed '>' checks never break even on a 32-bit 2 GiB ring buffer):

I doubt you can have one of those - there isn't enough kernel VA.
I'm not entirely sure it makes sense to allocate 2GB to any structure
even in 64bit - but others will disagree.

David

> 
>   if (watermark)
>           rb->watermark = min3(max_size, watermark, LONG_MAX / 2);
> 
> I'll wait a day or two for any further feedback before sending v2.
> 
> Thanks,
> Hans

