Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494608;
	b=cHxw9SQiMj/6CqQ/WfeXdVXMvwRAtUF1SApXXN0jlDX5VwhBaEmWP8rkyNy0S4BMLYVK
	 96TLadYCDH/Exryary8PuIYaHDc5HAVKYPQguyi0toCS0zoCmQr+F6dVvaZAZy7WmUA34
	 vXs2gIBojaI7+WQBVu+r9BNfSu5Av9/P0G/E0vmjE3Lr8skFds8eE/nLJPhlgge87zrLT
	 ZQqLuvecUmwbyC8Ozo+uFozfX0YBLBOfzDO5ucvC0TNAp2wyIAmGDG8h+O8WNVf6AHIeT
	 RO3e9NvpOuiXBVtG8cjMfg7qp4NBp4l+EVoqVlFYXp/buzziLUZ5Hf0Gz+tY4WiG6bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y5nVJtzlzx+Ej33DQGaL/sqhLPXUu309UfGmPzVAn0k=;
	b=xMr3SAj4DBIBwcx5MDv8ggxmeGMOO1oHyQj7N0+EAB7TEagv0LkmN1gXVEJOwzj+9MVq
	 R05sxN2fnMVDnk0800D5ftAoKFhv5d0QSAoSylKupySoDCRfr4yTAO+U919tqKlnX9rMO
	 0f1Rs9JLE0TBWVyadS+abQLmBxepbAtKdOYPBfgEBk3oadQkPe8t/wKDPLo7yQuKuonae
	 gHCVYZdHy3GKWZNjYAfdA8fB75H1h0oPj+1ciFmcHfFbW6D8EXoMXt4jU/47EuaMFWpUx
	 q8AzeHKOBatxxTBbSo/OKx1yi+pjip6kOKBr0sijPC5VmxVpxi9XHYgbNx+1hXQD6fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wW1gYLN8;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B184606A335
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 21:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B184606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wW1gYLN8
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1c00498b978so3113436c88.0
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 13:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798494607; x=1799099407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=y5nVJtzlzx+Ej33DQGaL/sqhLPXUu309UfGmPzVAn0k=;
        b=wW1gYLN8SgG7DoZxxGp6+0BWVJRgGN8wYeMTDzJxtnpA6KQHJIqBKFlK3dhd1mV4j8
         OU4CXjdl8VeUjuj8F791caWfRAHz+aNGjbaZKVeGyneqSF7mDFY+ZBzwuN1Vu2wTiEQS
         1fccr1mIi/UN4eNdrlAkTDwkmr+DBuap9cMCI+8BwO5h676Y/W3B8mpLZnbdk9elCHJ9
         PR1Uuo9/ilZyVN7LBz8dBmHqJD50sdNa52gPxahGZbQBOgkdnzfJIqxX2wrRl+eiYk49
         GSMJN6XJFlYtaju89BV42ftbeHXE1y1iKOwgcgCqI0ZVzau3F1+i3fT547k3yXQhRH7Q
         HGZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798494607; x=1799099407;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5nVJtzlzx+Ej33DQGaL/sqhLPXUu309UfGmPzVAn0k=;
        b=kRwdLh9wbWdZqyEbJheWeSsfNXz708RcIU2OCBq0GdKPxH8a0qQs0pdSOZti0/KnNj
         hcv6wnRJpgLaiCEjQaP5oD4tl798R0DQwGdll1jUslC/7PtycgYphNXfIeQiM+WA48Sw
         gnCJ3moA0JDIfVnq4rKmEkhcwn0dbSpl8UjiPaj5yFZuPZqzsKgPICgcAtrZYmFQ3WvY
         NlwnKpZJyBvCK02VkuU3kEBywKyQvFbjUk80Z5qfl7I2ScBq9fUW8QZ5D4utgXUkU9HD
         E8IdULWkWDWS6YFK1Di3dKAZkv6/OiBfuix6rSinQu4HS0v39yGcMbPnp9wLTPMocfas
         E3gw==
X-Forwarded-Encrypted: i=1; AL+hErGf4ewO43tncJ/6zE1tfmVa2N96GkAT2XsOqMvIatUkEAgbqgqCJ0BPkyueEOZUAo7BlKxc4qMkpTDHFOnZQ/hn@vger.kernel.org
X-Gm-Message-State: AB4q+uF3izAH07dhCSanP82Ozak6NUAtItlga+bDgC/ds4u0UuEaOHmj
	nBvlb8cegldDsVHHSyX0GnYSOljyyvuHmz193raNMgG9OTaJ71/K1VXm
X-Gm-Gg: AZFdTZcNXYHZeKrFYtkq+TRfD+FmJ1VQFiq92c1tHv4ponP3x7qQXeUUI63at0O8Z7j
	q8L945xxwsII2t+Bx7Eg5cgkbScXBuM2xVPqC+L6A7LDQDhWhJv2xT9tnbIOPpTE52KLSzMvwuM
	mUJJOARAnyeMHTLgkpRpMhs5YEbokVbji0PfBG5+8hiFt3/JUn7z8Z3WmYG5fZrfRCegwAWpZhM
	l5/kgT2uY7vQeq7sofIhZ9qP2dceBcZ0wk0DxbS1ltUPDkKJIpDGlAYnoJrRNLJaXxbt2Iuybs0
	RL2/HqeR/NzYMbvaYu3M73fGrJK/MXw5m60MYNMmMWosURc67k3f3WZctQG0zQagjIDIQzAXi7H
	lLdaRSJAU6M7OTkCzPRU+rvJ+9JyS9oThZ6ZJjeDKedMoxKdez6I42b9FTZJkOpsdthrK+RjahY
	yGrCt4X/8xJ96iCuXQeP4adCFx3sDf2ZP+Ys410vyr6Ze6n3Hy+46FWdkCPHYrfALqmw/KTLi6D
	AdqlHD9XyKG8D1DujNFjadUZa4pVTBmiGsnHnxwldOFQtITQNSA0Yzy6hTLNsV9g9Oynu/SynhT
	UHWudDAMUX0+MOIWIP2CtLLNKRj4UVYrM5t0F6vVDj2rVg48szYc0bk9fDYDOZabMlw=
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1c9aff44dfdmr20403310c88.0.1798494607086;
        Mon, 28 Dec 2026 13:50:07 -0800 (PST)
Received: from ehlo.thunderbird.net ([2804:2bf0:60e7:ae00:a2e1:5a83:d061:b3f9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm83051352c88.3.2026.12.28.13.50.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 13:50:06 -0800 (PST)
Date: Mon, 28 Dec 2026 18:50:02 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Namhyung Kim <namhyung@kernel.org>, Alireza Haghdoost <haghdoost@uber.com>,
 Lalit Maganti <lalitmaganti@gmail.com>
CC: Ian Rogers <irogers@google.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
User-Agent: Thunderbird for Android
In-Reply-To: <azLQBVTpLCpk7qaW@google.com>
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com> <20261219-perf-data-pprof-v1-3-c5c33b07f64d@uber.com> <CA+w=M=SatRQMcV9vD_wtc0vbBWF5uyZwhRe-4rSYX6NpS1BZCA@mail.gmail.com> <azLQBVTpLCpk7qaW@google.com>
Message-ID: <98100168-9756-48F0-B5FD-3138FF852AE0@gmail.com>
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



On December 28, 2026 6:09:25 PM GMT-03:00, Namhyung Kim <namhyung@kernel=
=2Eorg> wrote:
>Hello,
>
>On Sun, Dec 20, 2026 at 07:35:28AM -0800, Alireza Haghdoost wrote:
>> Hi Namhyung, Ian,
>>=20
>> Before I roll a v2 to address the valid points from Sashiko's review,
>> I wanted to check in on the overall direction:
>>=20
>>   1=2E Does adding --to-pprof to `perf data convert` make sense for per=
f?
>>   2=2E Are you okay with the small self-contained protobuf3 wire writer
>>      in util/pprof-proto=2E{h,c} or you prefer a different approach?
>
>Lalit is working on perfetto support [1] using perf script and there's a
>similar concern about the protobuf=2E  I think it's better to sync=2E
>
>[1] https://lore=2Ekernel=2Eorg/r/20261219030250=2E741496-1-lalitmaganti@=
gmail=2Ecom


I'll post a series for generating Firefox profiler  from perf data as well=
, planning to then move to perfetto output from perf data as well, not usin=
g perf script=2E

- Arnaldo

>
>Thanks,
>Namhyung
>

- Arnaldo 
