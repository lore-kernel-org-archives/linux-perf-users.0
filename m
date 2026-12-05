Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491756;
	b=aM2Rhi5N3SMxhvD/icGQfmQiqE9h66Fe4GP4WdrBaiSYo2JTm5l+rqnTas9Qcg/jk1Yk
	 HbHNX68FHHhPRfuIAMPB4Nuwx+ujasOUZd/mf29CArHOcAfrnXdIPFXmKjZq7DZ/p2wfK
	 NniburTMnuVwx8TilbyIV7FlOFqu+rivIBqSXCziAcB+9n1zdURPIMYg13JwUfsadlumx
	 KDi1zjUF1Vq14jKRKfSNj3MD3ylg0oMD+ROhmqlYokR11ZUA6wsaGHRD/GUUona3+AzKi
	 Rx+4mGnCR6NLbWjDCWuyBJ7VkGjvdIIyBvX8bqxys0B3byUO7zWTjc1ITVBHj6ONakQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XVAnoX9tYHVKXHZ6RgaRyYUx8xhpmBds7IILSkZwtIA=;
	b=YQ5f3ljGfCA6IGCibCDds6OZ/jbtN7cvHNJgbCOV5bOs26EmAqiFTE2HpusxK05kUdeP
	 /3cs3t32xhIDeY36sBpheU2qfULIxghUKxtjOJuiYBkXiuLKXFz+TVIdaClCoGlX5a1t9
	 Qsrh6xoXxP4HBUs8G/uxtrxIL85Q/e7PqLp4zALMwHEB6KixPiQogV4zsnOyOUI+qMcuJ
	 FxTVpQc7Xm2WoNHo++YaHZBBnZRAb0OX2BPu6jjOouA5xrzkHOzyfVNOWZl8+Eau7l67y
	 lpJfAf/UsTRZSDjPUcTwZS/sAGVK2+hTxfw9JzR6moZ0rayo6rHpVy1BVsL0azR7BRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9lvMmeO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C050606A31F
	for <linux-perf-users@vger.kernel.org>; Sat,  5 Dec 2026 17:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9lvMmeO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183801F0092B;
	Sat,  5 Dec 2026 17:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491756;
	bh=XVAnoX9tYHVKXHZ6RgaRyYUx8xhpmBds7IILSkZwtIA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h9lvMmeOo7xHB4PF2t2u+wN1Z19WpnsfFRwi24DZhLMvWun9Kupk5MFYnGmVe9b1B
	 +mrXuN4QfG8Jv6c0FgK9USqFU4LhWEu9WyTcU8Rvqeg2LYHqLMaW3y1i6mlFhvuJsT
	 3LeLAn9/KcblCGdTQZMcbbIODpkAIv+yF0/5j2KrnNzmXLaVGxQZKFR4cOhVMyG1Ah
	 EOeD7jxUHytfBKpkOBsbpHoWMwNsP+MJoEHDMKMmijj71sTbDhv9mK7tRZ/QWiq+aa
	 pESiIqrgA8dytsoDsqlTJb0UchbI02FTaOZOlJviJinPv0CPPR5ME5q7o4Bl2rOgIx
	 gPj1cJgI/JADw==
Message-ID: <sashiko-outbox-251768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH perf/core] perf: Save callchain->nr in perf_sample_data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiming Shi" <bestswngs@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261205170903.4178905-2-bestswngs@gmail.com>
References: <20261205170903.4178905-2-bestswngs@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 17:29:15 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> get_perf_callchain() releases the per-CPU recursion slot via
> put_callchain_entry() before returning, so a same-context callchain taker
> (e.g. a kprobe or BPF tracing program) on the same CPU can reuse the
> entry and overwrite entry->nr.
>=20
> perf_sample_save_callchain() folds data->callchain->nr into data->dyn_size
> for ring-buffer reservation and discards the count, while
> perf_output_sample() re-reads data->callchain->nr without READ_ONCE() to
> size __output_copy(). A rewrite between the two reads either writes past
> header->size into neighboring ring-buffer records or under-writes and
> corrupts record framing. For example, with a kprobe perf event on
> perf_output_copy() taking a callchain in the same hardirq context:
>=20
>   header->size =3D 48 bytes (reserved nr =3D 2)
>   copied       =3D 120 bytes (copied nr =3D 11, +72 bytes past header->si=
ze)
>=20
> Read data->callchain->nr once with READ_ONCE() in
> perf_sample_save_callchain(), store it in data->callchain_nr (which fits
> in existing trailing padding of struct perf_sample_data), and use that
> cached count in perf_output_sample() to emit nr and copy
> data->callchain->ip.
>=20
> Fixes: 5622f295b53f ("x86, perf_counter, bts: Optimize BTS overflow handl=
ing")
> Cc: stable@vger.kernel.org
> Reported-by: <co+a3fa2401636b2e85@bugs.sh>
> Assisted-by: LLM
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205170903.4178=
905-2-bestswngs@gmail.com?part=3D1
