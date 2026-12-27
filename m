Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367822;
	b=qGG+s31/Wr6nfIwRV4C/IgeHFgj5NGfdaIrp0gtAgfBYRHH9dnvnY896/6dYiOjuLIi3
	 xer2Ygr/W246Webm6t3SCK9DuEEPCnrKKC0h2t6F+8mS8OzsLXrfIIvyH+5QkYOW9PzVz
	 GIynuUCVTdfrPm3akNgQqB8VR8Cu8cWETUStC5/QkDAUN0b66B9oTTXPM5LDN/N+j+zzX
	 3n6azNYlBq4kOqZ1B01bj3YmEDiaTPS2yZf1yhTM9bBavc8cb7OzhERpBILRg/yQXuC3f
	 Vj3p7v0FxGF7zrCB4ljTZUuJ2lLPEzNBbUt0SPRMXRruNZvQPMdlojkCQ5vOkGzRUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367822;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=llL4iDvc1lsJ9LzoymoxyPcIcdfew5uFFBHxoegj9W0=;
	b=ZNDRdKnWjhY/t3sAo/725x1Hw2vV2xIuI/HnrP+bqAkkkAfslPO3tWwv4XfquSGoxUZE
	 jtAqp/3xWqnza/O6Bk9vmKWDI9VfMQRN5alRxtZdpDG3Y0kgtnsvqyr/KsR0b3FTDJx+N
	 88eISs3oG++F12alJtuO2bDdPMIvom9ax81kfmWEIjshR2AwqSQKiA31Qn1TA+EXabeax
	 N2cWI3QNsa9BR1yKRTDr36OJspOav1SXAEs8Kd3jOtCZpF+5OFesSrGUCIYsHFjuz1ckL
	 uRYQbFIStTgSzcMF+ZNO8xnkwD73ZT+Xk/d4lNPbWAEySjlQcSkDNwdAYVxK5gWQZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	dkim=pass header.d=crapouillou.net header.i=@crapouillou.net header.a=rsa-sha256 header.s=mail header.b=nKji2R5I;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED91606A31A;
	Sun, 27 Dec 2026 10:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=crapouillou.net header.i=@crapouillou.net header.a=rsa-sha256 header.s=mail header.b=nKji2R5I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crapouillou.net;
	s=mail; t=1798367812;
	bh=R+RaJ42CVoFTjspwCclphb7Y6u29WUHhV8MhwciW7Cg=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:From;
	b=nKji2R5IQ6dVI+WJsXU1LHCh+oQZhhG6ZalNXTb9JsxY0ikr/5kNw09WaoD/WxXyZ
	 9x7yjd16/3yEdxAHPWP70LauGkzGN/hKOnQwUbKrGWNlvkGcFaPm04vjZy6aJCUrxc
	 wNTGbRx09yMAjwuOWMJhQsq8RAAvCY+r3XcscukY=
Date: Sun, 27 Dec 2026 11:36:50 +0100
From: Paul Cercueil <paul@crapouillou.net>
To: =?ISO-8859-1?Q?Th=E9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
 John Crispin <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Huacai Chen <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Linus Walleij <linusw@kernel.org>
CC: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org,
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?ISO-8859-1?Q?Beno=EEt_Monin?= <benoit.monin@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Florian Fainelli <f.fainelli@gmail.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2_12/33=5D_irqchip/ingenic-tcu=3A_U?=
 =?US-ASCII?Q?se_a_raw_spinlock_for_the_shared_TCU_regmap?=
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-12-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com> <20261224-rt-mips-preempt-rt-v2-12-be8ce9341ef3@bootlin.com>
Message-ID: <755A2985-31CD-4170-A054-1C2B56FC2741@crapouillou.net>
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

Hi Th=C3=A9o,

What bothers me with this approach is that it loses the atomicity of regis=
ter accesses across the TCU drivers, which was previously guaranteed with t=
he use of a common regmap=2E

Cheers,
-Paul


Le 24 d=C3=A9cembre 2026 19:45:42 GMT+01:00, "Th=C3=A9o Lebrun" <theo=2Ele=
brun@bootlin=2Ecom> a =C3=A9crit :
>From: Florian Fainelli <f=2Efainelli@gmail=2Ecom>
>
>The TCU cascade reads the interrupt status and mask in hard IRQ
>context=2E The mask and acknowledge callbacks also access the same
>register map while holding the generic IRQ chip's raw spinlock=2E
>The default MMIO regmap spinlock can sleep on PREEMPT_RT=2E
>
>The TCU interrupt controller runs before the clock and timer drivers=2E
>Create the map here with use_raw_spinlock and register it with syscon=2E
>All TCU users then serialize register accesses through the same lock,
>including the clock event and clocksource callbacks=2E
>
>Sashiko flagged the TCU locking issue=2E On a CI20 keeping just the
>INTC cascade unthreaded still left the RT kernel unable to boot=2E
>With the TCU change it reached userspace and ran cyclictest on both
>CPUs=2E OpenAI Codex prepared and tested the change=2E
>
>Link: https://lore=2Ekernel=2Eorg/all/sashiko-outbox-281700@kernel=2Eorg/
>Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
>Signed-off-by: Florian Fainelli <f=2Efainelli@gmail=2Ecom>
>Signed-off-by: Th=C3=A9o Lebrun <theo=2Elebrun@bootlin=2Ecom>
>---
> drivers/irqchip/irq-ingenic-tcu=2Ec | 41 +++++++++++++++++++++++++++++++=
+++++++-
> 1 file changed, 40 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/irqchip/irq-ingenic-tcu=2Ec b/drivers/irqchip/irq-in=
genic-tcu=2Ec
>index eebfdf107bd9=2E=2E1076a80d5832 100644
>--- a/drivers/irqchip/irq-ingenic-tcu=2Ec
>+++ b/drivers/irqchip/irq-ingenic-tcu=2Ec
>@@ -10,6 +10,7 @@
> #include <linux/irqchip/chained_irq=2Eh>
> #include <linux/mfd/ingenic-tcu=2Eh>
> #include <linux/mfd/syscon=2Eh>
>+#include <linux/of_address=2Eh>
> #include <linux/of_irq=2Eh>
> #include <linux/regmap=2Eh>
>=20
>@@ -82,6 +83,44 @@ static void ingenic_tcu_gc_mask_disable_reg_and_ack(st=
ruct irq_data *d)
> 	regmap_write(map, ct->regs=2Edisable, mask);
> }
>=20
>+/*
>+ * The irqchip is the first TCU user=2E Publish one regmap for the IRQ,
>+ * timer and clock drivers before they look it up through syscon=2E
>+ * The cascade and clock event paths must be able to use it in hard IRQs=
=2E
>+ */
>+static struct regmap *__init ingenic_tcu_init_regmap(struct device_node =
*np)
>+{
>+	static const struct regmap_config config =3D {
>+		=2Ereg_bits =3D 32,
>+		=2Eval_bits =3D 32,
>+		=2Ereg_stride =3D 4,
>+		=2Emax_register =3D TCU_REG_OST_CNTHBUF,
>+		=2Euse_raw_spinlock =3D true,
>+	};
>+	void __iomem *base;
>+	struct regmap *map;
>+	int ret;
>+
>+	base =3D of_iomap(np, 0);
>+	if (!base)
>+		return ERR_PTR(-ENOMEM);
>+
>+	map =3D regmap_init_mmio(NULL, base, &config);
>+	if (IS_ERR(map)) {
>+		iounmap(base);
>+		return map;
>+	}
>+
>+	ret =3D of_syscon_register_regmap(np, map);
>+	if (ret) {
>+		regmap_exit(map);
>+		iounmap(base);
>+		return ERR_PTR(ret);
>+	}
>+
>+	return map;
>+}
>+
> static int __init ingenic_tcu_irq_init(struct device_node *np,
> 				       struct device_node *parent)
> {
>@@ -92,7 +131,7 @@ static int __init ingenic_tcu_irq_init(struct device_n=
ode *np,
> 	unsigned int i;
> 	int ret, irqs;
>=20
>-	map =3D device_node_to_regmap(np);
>+	map =3D ingenic_tcu_init_regmap(np);
> 	if (IS_ERR(map))
> 		return PTR_ERR(map);
>=20
>
