Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740459;
	b=L8My9WHgnx7od3S8a1yKYTY59obxpaGA3mQJR07CgdlEZ5VTvVzvpEWBY3c4asOQEEvM
	 f72jFSces1oW1tStJVqDQQfZQ2rrZ/juG4jpED9tFg8iJiggsdnLat14P+ocZAksLvGkk
	 jvikkjzT674fzYsh13NdUuxvU3fMsfjsCrA9WXyp8NXJfri0beOd5r5BJulW+9hzIJHUZ
	 gGpxiRsgZ5A3XBwy6mOPMn5IAJ1LtxeZmhl9InDJgSv8gExN5mrB9ey8waBlpMryK8lOJ
	 9TFeYm/vRa+MNBPbIaUxa/+nlUmLSslheKevDFLZ25zraN1YTgW23bcuQLRmAOpXI5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740459;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rJBvtKPfNliqbrQdjY0hoh+aGR/vn5rTBZZx1sZutos=;
	b=yNPHPB4sxViVXluI35G4eYaLUFNuAls/x2SgH8dTrJ54zMrMN0RU1gpbNY5Nkf5GDAZJ
	 Nn0SS1TI4KHKY4huC5zwOJ2XTh9354eKYScTnbbRzrBMvZuqrIO6xlDbOG3S0wnpy5aa3
	 scPI677eQX4elvUWwOzxniVhV1DKmLj4wwVDp831IyzAaZsL9wpACdLMrxLaBahMOo7vl
	 XHqzRHahbC2AhC4GUwzQj+rOkJobAeKwr2KI6EOQj3lIPOZ3XQmpHRbaXV2WyEZiqVFk5
	 UZFyoAZD0CB7jwBaRflpbtyBEwWH/0KRz/GFqv3+Cr/KoHfAVcv2UVPDEJ4F3niD87w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	dkim=pass header.d=crapouillou.net header.i=@crapouillou.net header.a=rsa-sha256 header.s=mail header.b=xxuFU27u;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F37606A683;
	Thu, 31 Dec 2026 18:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F37606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=crapouillou.net header.i=@crapouillou.net header.a=rsa-sha256 header.s=mail header.b=xxuFU27u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crapouillou.net;
	s=mail; t=1798740447;
	bh=rJBvtKPfNliqbrQdjY0hoh+aGR/vn5rTBZZx1sZutos=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=xxuFU27ugeKHEgNI3PesTVH5ZucyQPaobHZqpxluEs4MmT4Y+BTP/Ra59X1TrkGQN
	 HhM0ltCzQ6m6759DuCdGOwIIPP0Xwb37pr7PLMJFtZyRYpHmiAKqDfsKeZ1hFrdtmt
	 +er5xwnkMJn/wpVQy9AjMTE1tjjOZkdJKRbKvxY8=
Message-ID: <5ee553db5681163417aeaa7b93f5c0131a76f1e1.camel@crapouillou.net>
Subject: Re: [PATCH v2 13/33] pinctrl: ingenic: Use a raw spinlock for GPIO
 interrupt registers
From: Paul Cercueil <paul@crapouillou.net>
To: =?ISO-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>, Thomas
 Bogendoerfer <tsbogend@alpha.franken.de>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams	 <clrkwllms@kernel.org>, Steven
 Rostedt <rostedt@goodmis.org>, Peter Zijlstra	 <peterz@infradead.org>, Ingo
 Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland	 <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,  Jiri Olsa
 <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
 <adrian.hunter@intel.com>,  James Clark <james.clark@linaro.org>, Florian
 Fainelli <florian.fainelli@broadcom.com>, Broadcom internal kernel review
 list <bcm-kernel-feedback-list@broadcom.com>, John Crispin
 <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>,  Huacai Chen
 <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Thomas
 Gleixner <tglx@kernel.org>,  Radu Rendec <radu@rendec.net>, Linus Walleij
 <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	linux-gpio@vger.kernel.org, kvm@vger.kernel.org, Vladimir Kondratiev	
 <vladimir.kondratiev@mobileye.com>, Gregory CLEMENT	
 <gregory.clement@bootlin.com>, =?ISO-8859-1?Q?Beno=EEt?= Monin	
 <benoit.monin@bootlin.com>, Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Florian Fainelli
 <f.fainelli@gmail.com>
Date: Thu, 31 Dec 2026 19:07:20 +0100
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-13-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
	 <20261224-rt-mips-preempt-rt-v2-13-be8ce9341ef3@bootlin.com>
Autocrypt: addr=paul@crapouillou.net; prefer-encrypt=mutual;
 keydata=mQENBF0KhcEBCADkfmrzdTOp/gFOMQX0QwKE2WgeCJiHPWkpEuPH81/HB2dpjPZNW03ZM
 LQfECbbaEkdbN4YnPfXgcc1uBe5mwOAPV1MBlaZcEt4M67iYQwSNrP7maPS3IaQJ18ES8JJ5Uf5Uz
 FZaUawgH+oipYGW+v31cX6L3k+dGsPRM0Pyo0sQt52fsopNPZ9iag0iY7dGNuKenaEqkYNjwEgTtN
 z8dt6s3hMpHIKZFL3OhAGi88wF/21isv0zkF4J0wlf9gYUTEEY3Eulx80PTVqGIcHZzfavlWIdzhe
 +rxHTDGVwseR2Y1WjgFGQ2F+vXetAB8NEeygXee+i9nY5qt9c07m8mzjABEBAAG0JFBhdWwgQ2VyY
 3VlaWwgPHBhdWxAY3JhcG91aWxsb3UubmV0PokBTgQTAQoAOBYhBNdHYd8OeCBwpMuVxnPua9InSr
 1BBQJdCoXBAhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEHPua9InSr1BgvIH/0kLyrI3V0f
 33a6D3BJwc1grbygPVYGuC5l5eMnAI+rDmLR19E2yvibRpgUc87NmPEQPpbbtAZt8On/2WZoE5OIP
 dlId/AHNpdgAtGXo0ZX4LGeVPjxjdkbrKVHxbcdcnY+zzaFglpbVSvp76pxqgVg8PgxkAAeeJV+ET
 4t0823Gz2HzCL/6JZhvKAEtHVulOWoBh368SYdolp1TSfORWmHzvQiCCCA+j0cMkYVGzIQzEQhX7U
 rf9N/nhU5/SGLFEi9DcBfXoGzhyQyLXflhJtKm3XGB1K/pPulbKaPcKAl6rIDWPuFpHkSbmZ9r4KF
 lBwgAhlGy6nqP7O3u7q23hRU=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Th=C3=A9o,

Le jeudi 24 d=C3=A9cembre 2026 =C3=A0 19:45 +0100, Th=C3=A9o Lebrun a =C3=
=A9crit=C2=A0:
> From: Florian Fainelli <f.fainelli@gmail.com>
>=20
> With PREEMPT_RT and lockdep on the CI20, setting the GPIO interrupt
> type reports an invalid wait context. __setup_irq() holds the raw
> IRQ descriptor lock when ingenic_gpio_irq_set_type() reads the pin
> state. The MMIO regmap then tries to acquire a sleeping spinlock.
>=20
> The GPIO mask, acknowledge and interrupt dispatch paths also access
> the register map in atomic context. Use a raw spinlock so these
> operations remain safe with forced interrupt threading.
>=20
> OpenAI Codex identified the lock nesting from the CI20 boot trace,
> prepared the fix and tested it on the board.
>=20
> Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Reviewed-by: Paul Cercueil <paul@crapouillou.net>

Cheers,
-Paul

> ---
> =C2=A0drivers/pinctrl/pinctrl-ingenic.c | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/pinctrl/pinctrl-ingenic.c
> b/drivers/pinctrl/pinctrl-ingenic.c
> index e2c3ac8c1242..fbb9975db400 100644
> --- a/drivers/pinctrl/pinctrl-ingenic.c
> +++ b/drivers/pinctrl/pinctrl-ingenic.c
> @@ -4389,6 +4389,7 @@ static const struct regmap_config
> ingenic_pinctrl_regmap_config =3D {
> =C2=A0=09.reg_bits =3D 32,
> =C2=A0=09.val_bits =3D 32,
> =C2=A0=09.reg_stride =3D 4,
> +=09.use_raw_spinlock =3D true,
> =C2=A0};
> =C2=A0
> =C2=A0static const struct of_device_id ingenic_gpio_of_matches[]
> __initconst =3D {
