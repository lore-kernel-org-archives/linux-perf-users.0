Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673136;
	b=eqtpWkjAsE69XY0Yo+xwZ/60avaBJp1qNkkOmLCTgsXY71IDwAuu6SzdLLdibB709ff0
	 /fwRkrvKDPme7NSIG8t/ajBNK0vY7iQdZ0PH7SfNxCR0OivrnLfPJmPGPjtclVEGy6trB
	 h4G9BydLIh5OUn6YrFAMsfpXkn0QLwNlOa5dkI6UcTa7gxQhCEJyJB1cHh2viLQj3eGRM
	 HmzJKkvxvcdqSQlzwDgtuNnfWNBAFjZxWhUgOlRu8pV57TmVe1P9s8MdoDgoEYZgCJTcx
	 HpMOvmuxmW1H6IPaqXPus0x31uIHHWw8taNg+gEw5BoDHsTYwCk1C7PzzgaLUSRSAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/aIELsm/HMcJUfQ4OpXGaMcju+2W0qPKoXu5494uQHI=;
	b=Iwk6fwPlnVZnlDZ3VBcGPtofFaTbA7wkK+DyoGF6oJbMu9gHvRuENOTZJCkY0iQo3Pgs
	 QIFB41clYsg7VnKRi8gTqHqMPH7lRGfYoGHGDGZ/pH/JmL2tKJ7AbB1RM3NypmRvi3kMf
	 GYQ7L5kZRn1JS/E9j8AyuqIGiyqtQBF8Qq/h2x7/06B4HtE2oSwT+lmt/OMYJbM+hvK0U
	 r/jpxjWPSon5zI0p4AdbhJ+EiMe7ctGI+t9tPmDkY0hR7XSelGnOpdQ2X/kUjWsD2Lidc
	 s5+wW3vu64xCsdP7hPldFTOJl0wJhuMkMuRG9JjsjmFR3E1AkMoU2oH1TpAdcvtb/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwdI+uUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC27606A331
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 09:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwdI+uUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 516351F000D9;
	Sat, 19 Dec 2026 09:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673136;
	bh=/aIELsm/HMcJUfQ4OpXGaMcju+2W0qPKoXu5494uQHI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TwdI+uUViWl36okiAbC+KeINttOB/3fDP22HFzjpTkHrb6OiggPtQtNgdLsWcqjxr
	 /5nPmrKZtszW10zj1lfVBXEApa/tIqW5tMVFW5aDMrY019NXdYjK1cTlslJM6wXDOh
	 +11onoVB7hggJj6lWXWbgfRpD+hVrOvBjpzMHreAGJ+H/Fec5rLncFcum2g9nVFbKL
	 iYqrJqN9Qj1X+KgCIL1hyOHbzyC17hQGHV8nf9QxMw90HqiAXAZtp8U4ZQRbP7MKYS
	 MT/kfyZhhRXzLPEYc2d/et5IewdPIMV80+54/awiMwRsy6xZXbRwhMwefG+CG7IeI+
	 u0u9EJVw5Q0cQ==
Message-ID: <sashiko-outbox-279283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] devfreq: hisi: Add uncore frequency scaling via L3C
 PMU events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junjun Mo" <mojunjun4@huawei.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261219092230.1730096-1-mojunjun4@huawei.com>
References: <20261219092230.1730096-1-mojunjun4@huawei.com>
Content-Type: text/plain; charset=utf-8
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
Date: Sat, 19 Dec 2026 09:38:55 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("devfreq: hisi: Add devfreq-event support via L3C PMU"): 15
  potential issues (11 Medium, 4 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219092230.1730=
096-1-mojunjun4@huawei.com
