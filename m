Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326144;
	b=M5NTSv27SFnGQ61+MvoztQS0h7YxK6Y/ypnMto5QvXEZEN1ua5epMXWRMPAAY253Axyd
	 yFfijTDpjIQC8Nv8H6Xze4kFxGqIPDuA4jj/M38oyDbYqsbXo26e4gOWUQsHTWZ4aS2Nk
	 yxqr2g3zLdPLeW/ZhbI1Eyo3t4ccuoosC0DvI5dPjXNXg7xR+ilQ+iMLGqjnCgQiKyiRi
	 CsLtPZ98TdV43kP7AQkDsybuthSFor8+xIFA8nO5S9shzN0c3N+oJq8CA2QIz7UtYjDgu
	 vqltyAJ8bzCNLY9ACkS5c8Y8K/61Uu8pP05Xa/N4WkzIrmqSYgS89yMNtSvcblzlW4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3dQDEHQVOlANMc2XU9/oNA69tnwmOqf0WcYqUp1OEYo=;
	b=TS/SquzqT3zFaCTLVMqXFff++qFUj90wSRrlhwUWoyadfAe+qXryZfgvDo5CaK3WHG/l
	 ClwSVmzytMpuGh1oTaZMsLS4LLiIIqzQxDxC5qC4KrfHKWvqHaWOI9VmOFXK99vWgi3BY
	 Djz0Gam9oJs8t6Jnrp91lmNEIUk8yuEL3UoWlSjIv3mHAos2FNPM6CSLZeVsXjYBfLGKI
	 F7f/REHmM17Qb1I23kKMWa+fyzbfPIXuvXfeO5J+pWn+oztvU64AQPdOjExHPBzzzhWel
	 JgquHvvhFNP5pAAil2nMDVZUP5ICwim4MHWXmfofvlE3aJT9PsLokprlc0MDJdue+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PL0hA6FE;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14C4606A32D
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 19:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D14C4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PL0hA6FE
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so141247eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 11:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326143; x=1796930943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3dQDEHQVOlANMc2XU9/oNA69tnwmOqf0WcYqUp1OEYo=;
        b=PL0hA6FEmOk7s/fhZRn2Voldi9xJYJB6DQOUHLrGWcJhLGF42M9m7jPGw6dLVatKE3
         37LVavIt7awTA5afapWRPDACf7tGesTzeKA4HJQU2OIlDU5ARG2KrgJHtxAfUsb7W7jQ
         eNgFlwG7Mr5z1DAcaxtn3IAae4oIFtI/V/oLC6zhQB+FnOCpQQwnsbrCggyoFzJZEZvP
         4JDB6m6Uwu87FUKxzXvT23ZWr9FU0gDT+J13NsgZiU0eqddDEjcEOrUwmCDTUOWT1GGm
         /Kj5gccskHLEiqkP3iYJZWZSlwqouIGwcx3fFm7LXYEPUXzSkoyRzRqm85X8xq9ChY5d
         YCDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326143; x=1796930943;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3dQDEHQVOlANMc2XU9/oNA69tnwmOqf0WcYqUp1OEYo=;
        b=w9JvWtDvdugaUnyXxkrHzzgENRLNWPLETvV2u7Nkxj3XI1YRy6sCFGb8vxZ6Lt95MO
         3e04jvWFYwAweEayQV8czJ3+MBYeZh4D9gAgYV7zSA3A2xPgvEnQLhUgsCsd4rK+/qVV
         b1h7vghhYdmU87H/yQLRJJxAOWpQgyQD4lD9m0dDw/OrcZ3hdIYWFsNihNVaQ25tPP0p
         xjS5NdS6Luy0V8q/5fx7oIkRxE7jc/RuJeW4k7aGI2a4yadTXyk1aDD2Rch9Oq2BBYj2
         Kvhvc/Akkyx1K1YidVR39hfCBEQj26BFP10TV4sDubMnsi0UUKAKyCijfx1kD5msqp/r
         myfA==
X-Forwarded-Encrypted: i=1; AL+hErHS7Udxv3flGHVFUIRQpbBC5znQmJCCG4CPt0P/NjEDWDhPL+QeVyx2s9q39u8235vULUjdgl0R1b6z/E6zh3ib@vger.kernel.org
X-Gm-Message-State: APuU4Z8gimJSWv9GBaC7niWrjIqy7e/jWYdB+K7cBZZRsfosmQIb1rJJ
	Bp4tiUSMu7skNWK7uNL0kUJIYCpfugIIuqlM+DWIhbK6oQnpYzmaFbX/
X-Gm-Gg: AZFdTZdNL7zrY8O3MTzTMkCm5Adx71PwUI7VG14ddX67u4LMi7kHh7isN5MkyyBxyyL
	6NEISKvGhANzwAEAUuqxuYNxWiYvDoJZtd+pfdTBHXw2W2JtIc6031Si4VbzFgDDnA99Ht7WMyr
	imYV1efktkalg0AxJH7N1zWDvUXEd5MnU2XhAxiyncp/5H9osFrffG/FwITV3ig3P0kZqaw2MZH
	v5O8G9hHIJSr/fy08SpC/Se/TDPKXn810MENya6258Qho3DlN4BYvg3gqWyJUO5tZhWdeSe2zqP
	Pr8o2HhVidcv5HQ/RWnFlRaIKLHgFAzkSlXDzmhXGSTwZsVdFyWZOJEEeIujXmQe0d15xp/9JCN
	kMAe42YLJFVLMWtk6R3I+6YWaflkivUM0JwjcUWsF0CVIIlfrO1QpdL5Q/KCpOb6ukjhbRgVIUQ
	1Y17a5djLs5IOssHnV+rt1AWqttdH1Hf4fFzXqm/WKpv2pBL9FYmYJeiRWO2F8jnknMocBjWvY3
	vNxN0+BgfCNT90n5CeQYBxXWXNRuQQdtRF4GT6sWb/hIDjDu1Zz/Qzf7daGZnNf3roZ559Z8rqf
	ubzypzFST2bl0fEtN0nEVbkrepaFv5eGUVoD3yhrd94=
X-Received: by 2002:a05:7301:6908:b0:382:f0d4:1e77 with SMTP id 5a478bee46e88-38571219f03mr43283459eec.36.1796326142702;
        Thu, 03 Dec 2026 11:29:02 -0800 (PST)
Received: from ehlo.thunderbird.net ([2804:2bf0:60e7:ae00:8ad4:683b:c66e:1e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm90949898eec.0.2026.12.03.11.29.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:29:01 -0800 (PST)
Date: Thu, 03 Dec 2026 16:28:57 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Namhyung Kim <namhyung@kernel.org>
CC: Arnaldo Carvalho de Melo <acme@kernel.org>,
 Athira Rajeev <atrajeev@linux.ibm.com>, Ingo Molnar <mingo@kernel.org>,
 Thomas Gleixner <tglx@linutronix.de>, James Clark <james.clark@linaro.org>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v13_00/19=5D_perf_coverage=3A_A_?=
 =?US-ASCII?Q?harness_for_perf=2C_and_the_fixes_it_found?=
User-Agent: Thunderbird for Android
In-Reply-To: <axHBkx-zqTG3Vccu@google.com>
References: <20261125192312.34134-1-acme@kernel.org> <66F9D915-DB49-4567-B42E-9721EFFE03E7@linux.ibm.com> <awxey0an0NZxalnu@phoenix2> <awyyY4BlXb8lOrWX@google.com> <E26EB089-ECC5-404F-99C7-47A6A60A781C@gmail.com> <axHBkx-zqTG3Vccu@google.com>
Message-ID: <4D914371-C1BF-4930-88E2-A5EDCC44C5C0@gmail.com>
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



On December 3, 2026 4:22:59 PM GMT-03:00, Namhyung Kim <namhyung@kernel=2E=
org> wrote:
>On Sun, Nov 29, 2026 at 09:45:00PM -0300, Arnaldo Melo wrote:
>> On November 29, 2026 8:16:51 PM GMT-03:00, Namhyung Kim <namhyung@kerne=
l=2Eorg> wrote:
>> >Arnaldo, how do you want to process the series?  I'm not sure if they
>> >are independent or not=2E
>>=20
>> The two series are independent, but I think we should merge the tested =
one first, this series that Athira tested and provided his tested-by tag=2E
>>=20
>> I hope the other one gets tested next, but IIRC there's some Sashiko co=
mments I need to address that I'm waiting a while to respond to=2E
>>=20
>> I have one more than depends on this coverage infrastructure that I'll =
submit after this one is merged=2E
>
>I've applied the series except the patch 2 and 8 to perf-tools-next=2E

Thanks!=20

Any comments on why not to apply those two patches?

>I'll check if the other series still applies cleanly=2E

It should, it's independent of this one=2E Maybe it clashes somehow with o=
ther recent work in perf-tools-next, so better check=2E

- Arnaldo

- Arnaldo 
