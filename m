Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398246;
	b=dl1MTfor1JfGHsFXYoFn8XHPkz4AY3OTuN/v3y58gV1Ue6qhdTNko+Yf+qquixoFse0l
	 lYrZZCzYeBNH56xVk5okVlqR2eZ51HyNePyRSZbgjvGr4rg8OUi2inCMHSdgYzkAwUHH/
	 hTS8rAyaacWG+rlRTzExLUq9Z+h+zM0Erag04sImv4oRzZ88xHUg7bZlAFynmb3timP36
	 zrPiIlyP6PBmh9/zYzAM6toKHbdcEqolHg6ksuaSJ3tEoAzbANlSC+tjSQj2H39xKSP2j
	 9V3PWbIhEchYa8io8TJwQ6tVrRq3i8ug7rUb5MSEc0NYrVClaMP5+PM87WPO0DrcuJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398246;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Qy7rc5XZQhTyfrJr3cw8ASI4PVfsKixUXdvnCol0xg=;
	b=NYDPlHnpxADUR5V+dn+5+oDBvuxUFRdOS+dvuysceOrP6pUQyIB5EwlFRcRBpAQMYyhd
	 iv72rCRwEDUZw43gYEfCklDAIubPq8weyxH+42tGWDI/W14iJNbQA4pLI4oWRXeV53yoB
	 3JmEw3zGGYVHjljmOZKqO+KZM0Xs+T0eHwaVRIEHjutOqSDWzkyso+7To3dUOMb/wHQQS
	 +zNJFXo3irkAUx8VImtKCx9LzZ29x5g7CN8XSCuaC593HrI5mkuQzJd36Tuotk0+jwvng
	 PO1cW7RE5J3A2ZtLsIXXfBxKQz4VSU3m8uEMCpJzw5Plq52t0vyFZDirqjvLN9owuCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvDyiKez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85F6606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvDyiKez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CA2F1F00936;
	Wed, 16 Dec 2026 05:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398246;
	bh=3Qy7rc5XZQhTyfrJr3cw8ASI4PVfsKixUXdvnCol0xg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DvDyiKezhzGszVGe9hqBno1UPBBx60uhjoQ2sMBlWGZO+kjerY8VRmVDYfc9BARlc
	 jBmfWcCZzH/yxWIFbxvXGfZrVujDATXBXtkNd1w2SCwEIonbqtN5pqqocdyBG9zb3T
	 KOoC5c21G/9+mDJgaUZcqjCDD8jrhCdsRSuzDdsf5eapAGSWTQsle/Iv8tHuEb3dGP
	 ELZXrWvFYwdLlHeKj9x2JfSAwdH28qQWfq7DCWQgsyfZPFqPlTgpugZfR5MyExOvvv
	 98K07XsCbAkKlvvzkVAA43wmBdxUbZwHM8IBefbT8F6rCk3kH/SDeGRjJPcrSR0Z3i
	 Ez36PwFN+W9SA==
Message-ID: <sashiko-outbox-272148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] perf tool_pmu: Add network events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216045751.4034164-3-irogers@google.com>
References: <20261216045751.4034164-1-irogers@google.com>
 <20261216045751.4034164-3-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:17:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf tool_pmu: tool_pmu__net_load_group() sets loaded on
  earlier siblings
--

commit d9d4a21a4f80403390f5231d70d3a7bf172685d8
Author: Ian Rogers <irogers@google.com>

perf tool_pmu: Add network events

This commit adds system-wide tool PMU events for /proc/net/dev RX and TX
counters, with single-pass group reading and enable/disable synchronization
for grouped tool events.

> diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
> index 97846f36411bf..d66e7489b4980 100644
> --- a/tools/perf/util/tool_pmu.c
> +++ b/tools/perf/util/tool_pmu.c

[ ... ]

> @@ -1167,6 +1355,83 @@ static void tool_pmu__memory_load_group(struct evs=
el *evsel, int cpu_map_idx,

[ ... ]

> +static void tool_pmu__net_load_group(struct evsel *evsel, int fd,
> +				     const __u64 vals[NR_NET_EVENTS])
> +{
> +	struct evsel *leader =3D evsel__leader(evsel);
> +	struct evsel *member;
> +	struct stat st;
> +
> +	if (!(evsel->core.attr.read_format & PERF_FORMAT_GROUP) ||
> +	    !leader || !leader->evlist || leader->core.nr_members <=3D 1 ||
> +	    fstat(fd, &st) < 0)
> +		return;
> +
> +	for_each_group_evsel(member, leader) {
> +		struct perf_counts_values *m_count, *m_old_count =3D NULL;
> +		__u64 *m_acc, *m_start, cur_val;
> +
> +		if (member->disabled ||
> +		    !tool_pmu__net_events_compatible(evsel, member, &st))
> +			continue;
> +
> +		if (!member->counts ||
> +		    xyarray__max_x(member->counts->values) <=3D 0 ||
> +		    xyarray__max_y(member->counts->values) <=3D 0 ||
> +		    perf_counts__is_loaded(member->counts, 0, 0))
> +			continue;
> +
> +		if (!member->process_time.accumulated_times ||
> +		    xyarray__max_x(member->process_time.accumulated_times) <=3D 0 ||
> +		    xyarray__max_y(member->process_time.accumulated_times) <=3D 0)
> +			continue;
> +
> +		m_acc =3D xyarray__entry(member->process_time.accumulated_times, 0, 0);
> +		m_start =3D (member->process_time.start_times &&
> +			   xyarray__max_x(member->process_time.start_times) > 0 &&
> +			   xyarray__max_y(member->process_time.start_times) > 0) ?
> +			xyarray__entry(member->process_time.start_times, 0, 0) : NULL;
> +		cur_val =3D vals[tool_pmu__net_event_idx(evsel__tool_event(member))];
> +
> +		if (m_start) {
> +			if (*m_start !=3D INVALID_START_TIME && cur_val >=3D *m_start)
> +				*m_acc +=3D cur_val - *m_start;
> +			*m_start =3D cur_val;
> +		}
> +
> +		m_count =3D perf_counts(member->counts, 0, 0);
> +		if (member->prev_raw_counts &&
> +		    xyarray__max_x(member->prev_raw_counts->values) > 0 &&
> +		    xyarray__max_y(member->prev_raw_counts->values) > 0)
> +			m_old_count =3D perf_counts(member->prev_raw_counts, 0, 0);
> +
> +		perf_counts__update(m_count, m_old_count, /*raw=3D*/true, *m_acc);
> +		perf_counts__set_loaded(member->counts, 0, 0, true);
> +	}
> +}

[Severity: Medium]
Can setting perf_counts__set_loaded() on siblings that precede evsel in the
group permanently desynchronize them in perf stat -I?

read_tool_counters() visits counters in forward order and read_counter_cpu()
only clears loaded on visit.  If an earlier sibling like net_rx_bytes fails=
 a
transient read (such as an unretried EINTR in io__fill_buffer()),
read_counter_cpu() returns early with loaded still false.

When a later sibling like net_tx_bytes succeeds in the same interval,
tool_pmu__net_load_group() starts from leader and sets loaded =3D true on
net_rx_bytes after it was already passed.

On the next interval, read_counter_cpu() sees loaded =3D=3D true on net_rx_=
bytes,
skips reading, and reports the stale snapshot; net_tx_bytes then sets
loaded =3D true on it again, permanently latching net_rx_bytes one interval
behind.  Only pre-loading siblings after evsel would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216045751.4034=
164-1-irogers@google.com?part=3D2
