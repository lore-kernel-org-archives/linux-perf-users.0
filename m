Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373505;
	b=1bgqt/s1lNEanB3fbLXniLRf8Pn7n7paKGU4U9v0oY7JxSvTBBuKij93GRoA4cVP3Ayd
	 c680W8hDf1sZUHDJiA3WDB+SUa6q+hHgCX6M2jtxRlM7cK+80XimuxJLTnEyGZv4kerl1
	 oGOE5KuUUjBEiUlkwMkt1Qjr6RnOVIC7WgIwwgSMWeCYqj1CrLPumfZsBuRYRJ+D3Aj4e
	 zsr+m4qurXlNNXoW3cjEECJvO5WFc/2azHneMnWVx03mPa7U9ERGmVtZAwe9qcPekiONQ
	 rmLpm/bo2Wyawrp1Pqhl5xPOriXz376F739DJb2QlD6Ea93Fd4DHduBniOhw2RdU0CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RUaRQ79oFsP/T3OEdots6wlV65y1VN426iMbJ9VWPbo=;
	b=eYACktmM0kvTNogQ/rb4LJpaE4JTWq99n5GAdoZw15ise0JU/YAQRbitR+4shy6wVqJm
	 QTQxhvS2IM3VdG3fDuu2xe4jDvIIYEznC9j31NZpxhb9mi9Itn2Th81v/98XJbL1AdGeW
	 wOnpdtZ4TD5Vy+6tB7jhRxSgSK4iAmdvHDU//PoeL/G2c2oLYN8/9z6pvOU4GCKfHD4Bu
	 XV3eQAv1Q8/SKKCb3CrYBVaBxhlkIwS/MfX0/9XvYHE1chJtB+jyPzFj8qde8TB542cIy
	 jiAkgzXDuhBcGulTIieo0X2pN+HFL9TJqHKV0GAZrj8fRqNeiLEirFXV2ptpxXg9BxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENSU07lF;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAACA606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAACA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENSU07lF
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so1671769c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373504; x=1797978304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RUaRQ79oFsP/T3OEdots6wlV65y1VN426iMbJ9VWPbo=;
        b=ENSU07lFYKWXMdFpdpGintl+nMXxtCyUwLUoBadvYHLTBH4cR4u+q2ga1WHC8ir99I
         29Fps6Cw/tOurCO8B1piUB5CNQCRUGXwfdhloXp50CjDB/QNR6Bmm8MJz/t8R+vYQlYh
         JERNXzh0p5ZY5jzmpAGe5+04bw5cbDkzLZrzJOiQ4v2xg3TBzGyV5BlvdPtlT65cWZUe
         yIQTPdwtIfxv+N/F6rdLtmKBtL/29KGJhBV+2O+iaYPkqfv9t0STqRzwzLB/1BiYZxID
         1twN9Rpb01xWyQkBfwt0x8F6jhXrsn+wTib/955KH1TuPelW6luh1RcSaIiAQjRkFeFs
         E14w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373504; x=1797978304;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RUaRQ79oFsP/T3OEdots6wlV65y1VN426iMbJ9VWPbo=;
        b=wIbp8faAVm4VTUtQD2hPiJrWSkb165LIVEkpeGGXjwG6P9VjC8RtKK4EYgBFNcwM8e
         JTdQBH79XuFEaPrfqLuAQqtHCoEkcYXHNyfZ4wZEhHaw2YOiqZEDwhiDiXbFFANpSeGP
         Jt+2RwTYG43rSRdoFlqwE4av3L2gMNFBWj4V69tUZ5JIBv+KtFQ0i3JGNk0dxGsIp9uU
         g76Qcn9ZRKICvimiRpqLIcC5GXPJZdZpG1YRAbQCjEm73iQaWdE77423+sYuwMHSraTi
         pXhIHrsPwcPgIvQzODnUjSZV66Syckkf7hhosIAqiUy0dEntRBgQrh5oAwXiXQV44aH3
         RlPg==
X-Forwarded-Encrypted: i=1; AL+hErF28sAqgfyoDkiVxxvKok56+3dREoK5gE2jsxuItPzaruTOeZhgIDbCyUt+RSsRzMVjd+REnUZXJkVFRVYrst8l@vger.kernel.org
X-Gm-Message-State: AB4q+uHNmPJJd7huRmgWIOE+9X6d4FBklBiQ29zNgLf84QAB/GkqlOgD
	NAjSypVgnSVaZiHyNnpRL+XT3030OplcQOBn2Ru5NDs4r4HmPHFT1WfP
X-Gm-Gg: AZFdTZdPNlpX//kj0Slv3z3MFHX7ceewdfEKrFSHusgGev4dPPhFXyLhh2xr9MVF10P
	5eqYRW0S7H2bmaK5+zb7zEAobAY0bSHYzc0AoZO8qNqsjBdDePfXwcK1NWjx3fjRQpzAlCk/9MD
	hZrMqbOQHeoRXnlpFGKXLhau1DvZnTZCQf68RgI6mbkz/EcHJ8FX8+QViQKf7Oz4mKVIqKIGBox
	HO1yctpnj9JwuKVKykBX3hnRAfU33vdDTvmBkka7IjEny+w45/Q70giyoMeI6OmS5OXkYUoWnoz
	eGVUK9Icm/JfqhU9m9/beC2MhPq1pPNW/ww2HN36Vj3MqhrXAQw+P0vceG9Rb6VlCAZ6L+isZdP
	O35bahVkU+L9Rg3mu52t8WvarChz9Dgao5V1VpZEGR8BNqaVhqPgiWfA7gXLHWbuKEgABUAyeWP
	mOzVHQcRmpgw1qUpYgkdDgiUCxvtDRa+0n81pnbwt4kd3eFrSmXDr208zL02egpaxDTA19poQg+
	V8afYSA4RxFVBLai10FwfBCwHqp27ZwNrt/cc+qfVZ2+Gc2vSuh9tTo2a/v4rKoI5ur3g9Kg9g7
	b3iqrv1hbcUHPmVl34SGaScltUna6INMd9F8RL1hgPJBs4RtUwDX59QrHfBhUwWN
X-Received: by 2002:a05:701a:cc01:10b0:185:b157:f271 with SMTP id a92af1059eb24-1b8eddf572bmr162967c88.23.1797373503626;
        Tue, 15 Dec 2026 14:25:03 -0800 (PST)
Received: from ehlo.thunderbird.net ([2804:2bf0:60e7:ae00:cb5b:a9d:ad2b:101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm6374937c88.3.2026.12.15.14.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 14:25:03 -0800 (PST)
Date: Tue, 15 Dec 2026 19:24:57 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Namhyung Kim <namhyung@kernel.org>, Sasha Levin <sashal@kernel.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>
CC: Ian Rogers <irogers@google.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] perf build: Do not use the mypy cache
User-Agent: Thunderbird for Android
In-Reply-To: <ayFx70vmWfAxqcQJ@google.com>
References: <20261204164752.853673-1-sashal@kernel.org> <179654151587.3099664.17751006330912880418.b4-ty@b4> <20261214203934.2469454-1-sashal@kernel.org> <ayCrpX097Kxubzhy@google.com> <ayFx70vmWfAxqcQJ@google.com>
Message-ID: <73011CEC-A367-49AD-BFB2-3C926A184EB4@gmail.com>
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



On December 15, 2026 1:59:27 PM GMT-03:00, Namhyung Kim <namhyung@kernel=
=2Eorg> wrote:
>On Mon, Dec 14, 2026 at 06:53:25PM -0800, Namhyung Kim wrote:
>> On Mon, Dec 14, 2026 at 03:39:34PM -0500, Sasha Levin wrote:
>> > On Sat, Dec 05, 2026 at 11:18:35PM -0800, Namhyung Kim wrote:
>> > > Applied to perf-tools-next, thanks!
>> >=20
>> > Thanks! Could it go in through perf-tools for 7=2E4 instead?
>> >=20
>> > b3e9c396d0ac ("perf build: Make mypy build test opt-out (NO_MYPY=3D1)=
")
>> > is new in 7=2E4-rc1, so without this 7=2E4 ships with a perf build th=
at
>> > fails at random where a recent mypy is installed (2=2E4=2E1 in Kernel=
CI)=2E
>> > Their arm64 perf build of mainline has failed this way in 21 of 29
>> > builds since December 5, the last one on Sunday:
>> >=20
>> > https://files=2Ekernelci=2Eorg/kbuild-gcc-14-arm64-perf-6b1ed5201849c=
4b8720d6d9e/build=2Elog=2Egz
>>=20
>> Arnaldo, can you pick it up to perf-tools and send a PR this week?

Sure, I merged it locally, synced a one line CPU features=2Eh patch and th=
en got distracted with that python bug [1], that I'll not workaround in per=
f as the options I considered may be a trap in the future, as we discussed =
it's a matter of distros updating their python packages=2E

I'll publish it today so that it soak for a day or so in linux-next, then =
send it tomorrow afternoon or the day after=2E

- Arnaldo

[1] https://github=2Ecom/python/cpython/issues/160719


>> I think we can keep the duplicated patch in perf-tools-next rather
>> than updating the branch at this point=2E
>
>In case you need it,
>
>Acked-by: Namhyung Kim <namhyung@kernel=2Eorg>
>
>Thanks,
>Namhyung
>

- Arnaldo 
