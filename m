Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386513;
	b=vb5E+CuBBVJY09KD+Pf9k8/SQg9nq4pIk/JOrfwfHX3iYaN4qpagt1Xg/6Vi4bEC25JE
	 pz9WnXqFtJ2OZ0gguoPLKftOnNwIIgepsyFluOQA+DcjKIfqBd0b49bERTXKyjQ2RFFdt
	 +2OuBq1Y6C/ycnBhTK9PFAmv5Yd9XKlScqnyVebs6aU/u/WLjwREu/rZ+qjIQCVUp2h9U
	 +dbP1gZJlpVaUuzfMqDfT4r3htTKpTOvJuybuMuRZDXIW2ECz1eX2U3rh040JhmbdRBth
	 f1XQ7n5PYfhNJ0F5tfy2HnXnHch7inDUN6NrUwvaibH+p+iPmqkT7wieoEF1QgSJ9wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386513;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+/4oVFckvmneOo+ZwDEEzSVBmU7VsH9ZW+0bCbjvWw4=;
	b=r6ddrslCU09fHcaaiIxJryLbJdwUCm8HhNNai92EL0BvDh/9tis3o1P4Eh64VlUZ+vTi
	 etbBE3NTOuyVLttLV+FcLte+CWAReZtZ+d0arFkSfAbpzfyZrYxzHwLDDfZUkkICI+Zzz
	 inDuR+YhQDt9/cKo5VDBIm/dmdUruDa5bzsOiPRGTfd+Lyq/og73BgWQ5Ym6T/1vw8tAw
	 Zf9KqSpwDmF9lUttRXzapPohlZrrM4jHDTPixkJONoYAZz7/ui6bN1YZqxGZy02G1O7zU
	 txU2kgU0FfWxRNhEtKYiScNtKqIcWxPaqZfyju+1jylxTW5BAho82bIjyC53bkL3jMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNLYFXV+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01627606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 02:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNLYFXV+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79C911F00936;
	Wed, 16 Dec 2026 02:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386512;
	bh=+/4oVFckvmneOo+ZwDEEzSVBmU7VsH9ZW+0bCbjvWw4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TNLYFXV+IcQwIBlf6ZJxfMK8LAHKbduhaE8SeNROpgb/TVnFbn9l/Sk5YX3P3NMVK
	 sniFP91hWg6T8pawkIwgnYEiR/HDqT/fjyWBnnHL408MkuOx4yW2AAUmYwkqHDuxx4
	 hZ7E0ht4g1TChkfI4XLdOvP2rhCh89+mNlmXgp/8ThIM9OzYdkZpkDOdrpCYPKQ1nU
	 glL/FdK/t1Cq6VMksrctbsEwRVw+aNZoYARW22I0ST1nspK+CTD8/H72hZ3QtXcmC1
	 98i9BvASQPQaE9Vaa1BMc8f12CR5MBCdcqWqA4Qmcfvk5tAidMLb0Dd8xIjYUalpmN
	 ENTkfYK3OmPuQ==
Message-ID: <sashiko-outbox-271845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/6] perf annotate: Data type resolution  fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216014655.26066-1-acme@kernel.org>
References: <20261216014655.26066-1-acme@kernel.org>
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
Date: Wed, 16 Dec 2026 02:01:52 +0000

Sashiko has reviewed this 6-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014655.2606=
6-1-acme@kernel.org
