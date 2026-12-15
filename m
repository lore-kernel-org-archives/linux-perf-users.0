Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351606;
	b=fAxHPKmk+xlLpmGwg0/LFZH1Fog7EdIVl7h7V5nOykiYttQWcPbg9rU/zh8AE9DIIHlB
	 teMDhrE/cKLiiHmZ97TedbKCwnVtmmvOMGVljDGWyw/m16JKf3iQ6O73KGFyD2+KVcj+S
	 0kFaCVS8ljRc78s5FADTDNifksfK7qp6bgEZEdIlaEKbkSUqoW16AuvuHris3pm7iOs7w
	 IuyN//3MAvAggt3e/X/XjXgx3GROqBv7mjishk3Ep5S4XtSMX1wd9jSirqUwqw/cYCKej
	 Dss3/YrrgyN2v4seBoWifO6Ne439MJ3ns4VP769fHrlbNxDK1liTBjsG2gxBL5nxnZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p+gWYySyKNWuHSq4UwtO7NnmEi0XsZpYezZvTiK5ybQ=;
	b=bBnVAp2RJxBCTAbvfAsc8klpED/F9bUFgQ313Pbit//1hWQ2f+4Ap+jcxHvFUOJ9xHH1
	 wA2ho7BiKgTDgAejn7ly9GPLZKGPnokwLq8LwCZjXBa543eQiOZcE24ZaydEcL9LI9WsP
	 z+Pxue/QjXs5kszBmL0Ytds/vbm/z0eg8kIF9HkQeg4VhbtX7ZKSxburSnBzJ3w5hm/cs
	 BaSzYRba1Qy+SUyG4w8/nNNoTGmMhi8TIMeLBrLxX2oExiyMNBVj5Ys40/dNbNCDRrdnW
	 /t1ml6ZH22IKGes5qJm5S1GBtspA5SqeaG5RN3MqlQdwcQyAM0HE3WiiGnKpUwaLzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ccv+1FPG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36F9606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 16:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ccv+1FPG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6145C1F01565;
	Tue, 15 Dec 2026 16:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351605;
	bh=p+gWYySyKNWuHSq4UwtO7NnmEi0XsZpYezZvTiK5ybQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ccv+1FPGFvRQ2VBLRO9pbGbAkEZwsMlXsPO7hp8l/paVqy0nWBlylNj/PkeWh8p1m
	 HQKJKjE8Ec0qDfexTCA96WvRgfqoB2940+dnIeHrW8272F0UODvYLvEutTflhtPLeP
	 V4rrA53Yr2yx3OfFBp5x0TPPCw9h9k46VXQb7t8ewur3o9wdNhiO6WhTHFPTkc65Ta
	 MfQDTtRncgYotPO6JCtDbHC1aUqiX9hrA2JJ4UBHLBfAWgVqTnG4QNv0vmoC+wCF2v
	 jtjA3qOf9GifM8moEfNNmWBP9/3zD+StHXQVF8HfICLfsq1SoBO4eyIcgINRggECH9
	 QmHVwXST1id8Q==
Message-ID: <sashiko-outbox-271069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24] perf stat: Refuse a group mixing tool and kernel
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261215160512.1227308-1-takano32@gmail.com>
References: <20261215061340.253331-1-takano32@gmail.com>
 <20261215160512.1227308-1-takano32@gmail.com>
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
Date: Tue, 15 Dec 2026 16:20:04 +0000

> A tool event has no kernel counterpart: user_time and system_time read
> /proc/stat, or /proc/<pid>/stat for a workload, and duration_time keeps i=
ts
> value in perf itself.  perf-list(1) says events from different PMUs cannot
> be grouped except for some software events, and the tool PMU counts as
> software, so a tool event stays in the group the user wrote.
>=20
> A group of a tool event and an event from a different software PMU, such =
as
> cpu-clock, is split by the parser, and evlist__check_cpu_maps() takes out
> members whose CPUs do not match the leader under -a or -C.  hwmon and drm
> events are from PMUs perf does not open with perf_event_open() either, so=
 a
> group that mixes one of them with an event the kernel opens cannot be
> counted.  What is left is a group that holds both kinds of event.
>=20
> Before this change, with user_time or system_time as the leader,
> get_group_fd() handed the procfs descriptor to the members and the kernel
> [ ... ]
> Link: https://lore.kernel.org/all/sashiko-outbox-270059@kernel.org/
> Cc: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> Cc: Ian Rogers <irogers@google.com>
> Suggested-by: Namhyung Kim <namhyung@kernel.org>
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215160512.1227=
308-1-takano32@gmail.com?part=3D1
