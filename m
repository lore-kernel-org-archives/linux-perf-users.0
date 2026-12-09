Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810635;
	b=AebvnKvpv+yFZyyCXZtLH9ufRyITbvs19TZ5ocS9p0qQMxkPbmiY064p8PwWxR0hM+lL
	 hT4rU7MjMz5esYtDU8LOcgytetU6qlVLFmFvtnjEPC2MsDVcq3XR5EsqiGXYL1+epsxqL
	 oQL49Olc+XWRJaXoqpjjijHlQysXfmi9agPwvZW3k9/H7nS1AILlI0yY4K/Jtt2MhG1nT
	 YPmAQeFEKU8Gil+cI9zBuPtIl06LvcSK1XwgCrQ/hWWtrEgcdP8+3wAiIx1C2C/IjsmT7
	 K5DHh/Tct12UtAsEJ8c8DUYI6Fhd2lIZeteWf9i1PyR5azc5ZQlj/WioERofOorNXHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ObkBf+V+w2HggqkkYyZZqpSNnctyG2u/RkN9yqAemok=;
	b=YMiXsprbY30A3tWVVD4aozTNBKNDq8Cd1DU/AVFebgYYpZXPXzQK5c1VcjJpz+Et+2RB
	 /caehDKz2OykITj1F4JULiX3Uo1VpbmVk6UCcnv74LPIqvypSS4kOMOJLxIrJBrDStp9w
	 2roTcEyhROk1v5eSTmnQNbnbR8b9/9oa13IWG/aLXlPrXE94Y6e6kANuMQTNiewXXHu7I
	 yzZjMjGuAtw9ZwTjqd+x0ffV0KY661qyoIUjJpL0TIE8mtPoDA1IL9wwMPQYZ/CoYGaug
	 YAugwp7pivuzGlcnXsfjwFRPEhazOC5BV7D0ufeWXH2bct1B0QSPKwScS59KXvlBMEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWuYMoe3;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAB3606A32D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 10:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DAB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWuYMoe3
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b439e37813so472668a91.3
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 02:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810635; x=1797415435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ObkBf+V+w2HggqkkYyZZqpSNnctyG2u/RkN9yqAemok=;
        b=OWuYMoe3NGEMWKywEqTZtuxiEgiCFJbIkqdiK/PUnTjoJZIlJbHQKaHBXmRFPRDhmK
         lwL9xTCUaujr41JTk0SecqYbML0g3qG04QyOyxybFyCA0jisLl2vVI3jM65j82R5f6Wi
         3+mM3uMYztopodgev9Sgp72uZt7iHdadz1v9NvFGn+UDg9g+WzSYggDCllVoBuin4Y/+
         fC0OWf6+vdwoZcM/n6sOYv+8px2bmsenIK+b1M/m1MA4AoeV4mNaY5vJtV77Gwnvel7T
         V2FWr85FNXa026ojXs8lX1o315JR0waYLLpb0mzIGDfv1vk3xU9b0P5NNNbwPL6cMery
         7XCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810635; x=1797415435;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ObkBf+V+w2HggqkkYyZZqpSNnctyG2u/RkN9yqAemok=;
        b=CHy8WdRdahZ/pQSlxyJvEL14QjkiR7a7H+0IIYhwIxMkRa2JAnLnymgh5IdjTTax8n
         ZIpDloh1IYxy3vO4H4kPYCPTHIyyAUz2iH8kS8MaSUIIbbvzFdvPCJwtqTAk/yyry6Rp
         SPZQVZr12qZr411YDpt0XoLI/ohUiB28FyS3XxVkkxQLXSjbbN81f/sgqtc1SvR/69iD
         +cdrzqbbJxzl03w0l5IznR3Y2y2Tn0OACfhIFyy2yAOR0l0Ibr3GHo1On39A9uzlGg3e
         UT5kLfhh1h61YlKot8B/MRAR/st6HsNoW5i8QYiE18ESGIalZeyefL51Asidx0WjgNy4
         dB6Q==
X-Forwarded-Encrypted: i=1; AL+hErH/75Tr1fj9U/NcgPMjpzS1bLtR5i7Iv+NHBlleJiqm6EhinOvBDvIgkL/Ofh2hu+bRRmEC7Jnl/tbChdAHIRPU@vger.kernel.org
X-Gm-Message-State: AB4q+uFdi5xQcv4cztWSYbU26K/V3POv3FIv7QrTUbMvhc9CwpFcOcIz
	7K47HFg+Fzo8hwNSrv0FTlVuGBjNJ8uGUgo04JojifriyX/mqbR7BdUo
X-Gm-Gg: AZFdTZeYR4Fn8wqtWG8OR3zNzuaM88CyibgGmSoZPyblmHPon+I2NIeunaZKk14v4S6
	lUJO7zK3wrgAcxXePAcePD06TkkO7qidhtga2dOTfqvUJ6879ngQzkH4ZD1eE67LlPeqgn0h909
	8cYQ/7Z1cIenUCMdwdep6T2kBtQG3i/hx8yEHFqwUWG90miW+S9JYE8/Ptcuqol7NOyJjOml5YR
	nfGRSvMOzYL1aMHXt2I5yLkgq6qwRxzcAGpbw5Ia5fV92iaPt+usN1wIEV22M0SDO4wrs0FdXzz
	sTLjyi2dEJrhsK/QGYRsxgUAM3g0gLI4e+VOf1dBNPfKrKH2h/AZkSJISADfXrqg2ohsX92R/8H
	Nn4gqQmOTEgb/ZOTVf02sTmNxE5AwnN927MmUBkXR6KPwzgwGF8Hp8XgPb+2QnVh0jZLoin8jbD
	Dra/4TXsoU7IkXEUkMwoEbdNgHLb3vHUu/GjVJV96oDiW8bR4fw+uW1UabhJPBn1WqTzk0Jr7Ug
	s6ipDPp+fryJtVlBCHyAonzXahUG+z0a5Y7GRdbjmspm8qynlxj32/COe02N3mgkf1z2iA+5qE2
	t321kw9AesZEqy//IkILtKgYFaa040jooXB1inl2kolSj2ZxU1ZKipdDnmSsISwm
X-Received: by 2002:a17:90b:17ce:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b86f6db270mr2340479a91.36.1796810634516;
        Wed, 09 Dec 2026 02:03:54 -0800 (PST)
Received: from ehlo.thunderbird.net ([186.208.68.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7b2782sm1396521b3a.21.2026.12.09.02.03.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:03:53 -0800 (PST)
Date: Wed, 09 Dec 2026 07:03:48 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Namhyung Kim <namhyung@kernel.org>, Lalit Maganti <lalitmaganti@gmail.com>
CC: acme@kernel.org, irogers@google.com, wusamuel@google.com,
 james.clark@linaro.org, adrian.hunter@intel.com,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf python: Accept events larger than union perf_event
User-Agent: Thunderbird for Android
In-Reply-To: <axj7rCbPtqy-lafh@google.com>
References: <20261018074528.974953-1-lalitmaganti@gmail.com> <CAG2KctqPvou3A_EGiov9yZJrCWMmoEX-k4-Or-RGj_Cxdtc7Fg@mail.gmail.com> <CAP-5=fX6aqHuaV5c+Kfk5iY7SWgXKu+kWX+ReQ4agqkHg89tUA@mail.gmail.com> <BCA0C66E-7AF5-4368-AAE3-FB96B09712A6@gmail.com> <20261207160600.1481471-1-lalitmaganti@gmail.com> <axj7rCbPtqy-lafh@google.com>
Message-ID: <01D09578-33D1-44AD-8A4D-D8F3CCBF4724@gmail.com>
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



On December 9, 2026 3:56:44 AM GMT-03:00, Namhyung Kim <namhyung@kernel=2E=
org> wrote:
>Hello,
>
>On Mon, Dec 07, 2026 at 04:06:00PM +0000, Lalit Maganti wrote:
>> On Mon, Nov 9, 2026 at 8:02 PM Arnaldo Melo <arnaldo=2Emelo@gmail=2Ecom=
> wrote:
>> > I'll pick it for v7=2E4,
>>=20
>> Hi Arnaldo,
>>=20
>> Gentle ping on this one: I don't see it in perf-tools or perf-tools-nex=
t
>> yet=2E
>
>I can pick it up to perf-tools-next then=2E

Yes, please=20

- Arnaldo 
